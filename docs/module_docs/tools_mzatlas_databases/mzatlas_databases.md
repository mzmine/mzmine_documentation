# **mzatlas databases**

!!! info "NIST library"

    You can obtain the latest NIST library (NIST26) for use in mzmine through
    [mzio.io/nist](https://mzio.io/nist/).

mzatlas databases are spectral databases that the
[Spectral library search](../id_mzatlas_library_search/mzatlas.md) searches together with
imported [spectral library files](../io_spectral_library_import/supported_spectral_libraries.md).
A database can hold high- and low-resolution MS2 spectra in both polarities, GC-EI-MS spectra,
and compound information such as retention indices. One example is the NIST26 library.

Unlike library files, mzatlas databases are installed once on your computer or in a shared folder.
They are then available in every project without importing them again.

## **Install mzatlas databases**

mzatlas databases are delivered as database files, for example `nist26.mzatlas.zip`.

1. Drag and drop one or more database files (`.mzatlas.zip` or `.mzatlas`) onto the mzmine main
   window. The **Install mzatlas databases** dialog opens.
2. Select the databases to install. The **Status** column compares each file with the installed
   version: **New**, **Update (newer)**, **Same release (reinstall)**,
   **Different release, same date**, or **Older than installed**. mzmine asks before it installs
   an older release.
3. Under **Install into**, choose the folder for the databases. **New folder...** selects another
   folder and adds it to the [additional database folders](#settings).
4. Click **Install**. mzmine shows a notification when the installation is done.

The **Size** column shows the disk space each database needs, in GB. Make sure the target folder
has enough free space.

[![Install mzatlas databases dialog with the NIST26 database selected for installation](install_mzatlas.png)](install_mzatlas.png)

## **Manage mzatlas databases**

:material-menu-open: **Tools → Libraries → mzatlas databases**

or click **Manage databases** in the database selection of the
[Spectral library search](../id_mzatlas_library_search/mzatlas.md#mzatlas-databases).

The database manager lists all databases that mzmine finds in its database folders. Select a
database to see its details on the right.

[![mzatlas database manager with the installed NIST26 database and its details](mzatlas_db_manager.png)](mzatlas_db_manager.png)

The table shows for each database:

- **Database** and **Version**
- **Access**: **Open** or **Licensed**
- **Spectra of**: the kinds of spectra it contains, for example high-resolution MS2 or GC-EI-MS
- **Spectra** and **Compounds**: the number of spectra and compounds
- **State**:
    - **Ready**: the database can be searched.
    - **Loaded**: the database is in memory, so searches start faster.
    - **Locked: no key**: a licensed database that is not unlocked on this computer. Contact
      [mzio.io/nist](https://mzio.io/nist/) to obtain or renew the license.
    - **Outdated release**: this mzmine version cannot read this release. Install a current
      release. **Remove release** deletes the old one, but older mzmine versions on this computer
      may still use it.
    - **Needs newer mzmine**: update mzmine to search this release.
- **Location**: **Per-user folder**, **Additional folder**, or **Other database root**

The details panel shows the number of spectra and compounds for each kind of spectra and polarity,
the compound catalog (compounds, retention indices, retention times, and CCS values), and the
**Search groups**. You can select these groups, such as **ALL_GC_EI**, **ALL_MS2**, or **nist**,
in the [Spectral library search](../id_mzatlas_library_search/mzatlas.md#mzatlas-databases)
instead of single databases.

**Refresh** scans the database folders again, for example after you copied a database into a folder.

### **Settings**

Change the settings at the bottom of the manager and click **Apply**.

#### **Additional database folders**

Folders that hold mzatlas databases, in addition to your per-user folder. Use them, for example, for
a shared network folder, so that a team installs the databases only once. Click **+** to add a
folder.

#### **Search memory**

How much of the searched databases is kept in memory, so that searches do not read spectra from
disk:

- **Auto (1/8 of RAM)** _(default)_
- **All in memory**: no limit; fastest, but needs the most memory.
- **Off (read from disk)**: least memory, slower searches.
- **Custom (GB)**: up to the given amount.

#### **Keep engine loaded**

How long the databases stay loaded after the last search: **1 min after use**,
**10 min after use** _(default)_, **1 h after use**, or **While mzmine is open**. While loaded, mzmine
uses about 2 to 5 GB of memory for the databases. After they are unloaded, the next search takes a
few seconds longer to start.

## **Search mzatlas databases**

Use the [Spectral library search](../id_mzatlas_library_search/mzatlas.md) and select the
databases in its **mzatlas databases** parameter.

{{ git_page_authors }}
