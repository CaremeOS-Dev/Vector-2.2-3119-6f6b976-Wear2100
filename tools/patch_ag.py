#!/usr/bin/env python3
"""Restore the module dex list in ag.writeToParcel, filtered to live descriptors only.

ag.b carries the rewritten module dexes (ObfuscationManager.obfuscateDex output adopted into
ParcelFileDescriptor k9.b).  It is the only route by which a module's classes end up matching
the framework's runtime-renamed API package; emptying the list stopped the EBADF crash but
also removed that route, so modules linked against the legacy names and every interface call
failed with AbstractMethodError.

Serialising a closed descriptor throws out of nativeWriteFileDescriptor and aborts the whole
binder reply, hence the filter.  It lives in its own static method with one register per value:
doing it inline reused a register for both a ParcelFileDescriptor and an int, and ART's
verifier rejected the resulting merge as Conflict.
"""

PATH = "dsrc/ag.smali"

HELPER = """.method private static v71(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :v71_done

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :v71_loop
    if-ge v2, v1, :v71_done

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk9;

    if-nez v3, :v71_next

    iget-object v4, v3, Lk9;->b:Landroid/os/ParcelFileDescriptor;

    if-nez v4, :v71_next

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v5

    if-ltz v5, :v71_next

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :v71_next
    add-int/lit8 v2, v2, 0x1

    goto :v71_loop

    :v71_done
    return-object v0
.end method
"""

METHOD = """.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 7
    .line 8
    .line 9
    # vector71: only descriptors that are still open may be serialised.
    iget-object v1, p0, Lag;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Lag;->v71(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    .line 10
    .line 11
    invoke-static {p1, v1, p2}, Lni;->m(Landroid/os/Parcel;Ljava/util/ArrayList;I)V

    .line 12
    .line 13
    .line 14
    iget-object p2, p0, Lag;->c:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 17
    .line 18
    .line 19
    iget-object p2, p0, Lag;->d:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 22
    .line 23
    .line 24
    iget-boolean p2, p0, Lag;->e:Z

    .line 25
    .line 26
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 27
    .line 28
    .line 29
    iget p2, p0, Lag;->f:I

    .line 30
    .line 31
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 32
    .line 33
    .line 34
    iget-boolean p2, p0, Lag;->g:Z

    .line 35
    .line 36
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 37
    .line 38
    .line 39
    iget-boolean p2, p0, Lag;->h:Z

    .line 40
    .line 41
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    .line 43
    .line 44
    iget-object p0, p0, Lag;->i:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 54
    .line 55
    .line 56
    sub-int p2, p0, v0

    .line 57
    .line 58
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 62
    .line 63
    .line 64
    return-void
.end method
"""

src = open(PATH, "r", encoding="utf-8").read()
lines = src.split("\n")

start = end = None
for i, ln in enumerate(lines):
    if ln.startswith(".method public final writeToParcel(Landroid/os/Parcel;I)V"):
        start = i
    elif start is not None and ln.strip() == ".end method":
        end = i
        break

assert start is not None and end is not None, "writeToParcel not found"
print("replacing %d..%d" % (start + 1, end + 1))

block = METHOD.rstrip("\n").split("\n") + [""] + HELPER.rstrip("\n").split("\n")
out = lines[:start] + block + lines[end + 1:]
open(PATH, "w", encoding="utf-8", newline="\n").write("\n".join(out))
print("done, %d lines" % len(out))
