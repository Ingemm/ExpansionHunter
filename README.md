
# Expansion Hunter: a tool for estimating repeat sizes

There are a number of regions in the human genome consisting of repetitions of
short unit sequence (commonly a trimer). Such repeat regions can expand to a
size much larger than the read length and thereby cause a disease.
[Fragile X Syndrome](https://en.wikipedia.org/wiki/Fragile_X_syndrome),
[ALS](https://en.wikipedia.org/wiki/Amyotrophic_lateral_sclerosis), and
[Huntington's Disease](https://en.wikipedia.org/wiki/Huntington%27s_disease)
are well known examples.

Expansion Hunter aims to estimate sizes of such repeats by performing a targeted
search through a BAM/CRAM file for reads that span, flank, and are fully
contained in each repeat.

Linux and macOS operating systems are currently supported.

---

## Containerized Build & Usage (Podman/Docker)

To simplify installation and bypass restrictive corporate proxies, this repository includes automated scripts to build Expansion Hunter inside a Podman/Docker container.

### 1. Building the Image

A dedicated bash script is provided to safely download necessary dependencies (like Boost) and compile the image using your host's proxy settings.

Make sure your proxy environment variables (`$http_proxy`, `$https_proxy`) are set, then run:

```bash
chmod +x build_expansion_hunter.sh
./build_expansion_hunter.sh
````

This will generate a local container image named `expansion-hunter:local`.

### 2\. Running the Tool

To run Expansion Hunter, you must mount your local data directory into the container so it can read your BAM/CRAM, FASTA reference, and Variant Catalog files, and write the output back to your disk.

Use the following template to run your analysis:

```bash
# Define where your data lives on your host machine
DATA_DIR="/path/to/your/genomic_data"

podman run --rm \
    -v ${DATA_DIR}:/data:Z \
    expansion-hunter:local \
    --reads /data/sample_aligned.bam \
    --reference /data/hg38_reference.fasta \
    --variant-catalog /data/variant_catalog.json \
    --output-prefix /data/results/sample_output
```

*(Note: If you are using Docker instead of Podman, simply replace `podman` with `docker` in the command above. The `:Z` flag ensures proper SELinux permissions for mounted volumes).*

-----

## License

Expansion Hunter is provided under the terms and conditions of the
[PolyForm Strict License 1.0.0](https://www.google.com/search?q=LICENSE.txt). It relies on several third party
packages provided under other open source licenses, please see
[COPYRIGHT.txt](https://www.google.com/search?q=COPYRIGHT.txt) for additional details.

## Documentation

Installation instructions, usage guide, and description of file formats are
contained in the [docs folder](https://www.google.com/search?q=docs/01_Introduction.md).

## Companion tools and resources

  - [A genome-wide STR catalog](https://github.com/Illumina/RepeatCatalogs)
    containing polymorphic repeats with similar properties to known pathogenic and
    functional STRs
  - [REViewer](https://github.com/Illumina/REViewer), a tool for visualizing
    alignments of reads in regions containing tandem repeats

## Method

The method is described in the following papers:

  - Egor Dolzhenko, Joke van Vugt, Richard Shaw, Mitch Bekritsky, and others,
    [Detection of long repeat expansions from PCR-free whole-genome sequence data](http://genome.cshlp.org/content/27/11/1895),
    Genome Research 2017

  - Egor Dolzhenko, Viraj Deshpande, Felix Schlesinger, Peter Krusche, Roman Petrovski, and others,
    [ExpansionHunter: A sequence-graph based tool to analyze variation in short tandem repeat regions](https://academic.oup.com/bioinformatics/article/doi/10.1093/bioinformatics/btz431/5499079),
    Bioinformatics 2019
