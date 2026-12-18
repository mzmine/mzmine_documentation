# Interactive Feature-Based Molecular Networks (FBMN) & Ion Identity Molecular Networks (IIMN)

## **Description**

:material-menu-open: **Visualization → Feature list → Feature overview / Interactive Ion Identity Molecular Networks**

[![Interactive network dashboard with the graph, selected node annotation, and feature table with chromatograms and sample abundances](network_dashboard.png)](network_dashboard.png)

[Molecular Networking](../../module_docs/group_spectral_net/molecular_networking.md) is available in mzmine or through other tools (GNPS, matchms) and connects mass spectra of molecules based on the similarity of their fragmentation patterns. However, during ionization, molecules commonly form multiple ion species with different fragmentation behavior. As a result, the fragmentation spectra of these ion species often remain unconnected in tandem mass spectrometry-based molecular networks, leading to redundant and disconnected sub-networks of the same compound classes. 

To overcome this bottleneck, mzmine employes **Ion Identity Molecular Networking (IIMN)** module. This module unites chromatographic peak shape correlation analysis with molecular networks, which is able to connect and collapse different ion species of the same molecule. This feature relationships improve network connectivity for structurally related molecules.

This module can be used to reveal unknown ion-ligand complexes, enhance annotation within molecular networks, and facilitate the expansion of spectral reference libraries. 

:material-lightbulb: Using IIMN it is possible to query [GNPS](https://external.gnps2.org/gnpslibrary) and other spectral libraries for matches.

More detailed description of theory behind IIMN can be found in the following video:

<iframe width="560" height="315" src="https://www.youtube.com/embed/UnqVtZngzl0?si=qpwvpW-0HT2H2ZAF&amp;start=2517" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

## Explore a network

Select a feature list containing relationships from molecular networking or ion identity networking
before opening the dashboard. Select a feature in the table to inspect its node and connected
features. The dashboard links the graph with the feature table and updates the annotation view when
you select a feature. Open **Filters** above the graph to choose the visible relationship types,
such as MS1 feature correlations or MS2 similarity edges. The choices depend on the relationships
in the selected list. Use **Collapse ions** to group related ion forms into a neutral molecule node.
Use the **Edges** table to inspect an individual connection.

{{ git_page_authors }}
