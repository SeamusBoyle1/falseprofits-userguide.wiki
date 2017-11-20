The source code for False Profits is hosted on [GitHub](https://github.com/programmingproject1-org/falseprofits).
You can download a tagged release from the [Releases](https://github.com/programmingproject1-org/falseprofits/releases) page, or you can clone the source repository using Git.

The source code includes a script to build False Profits, this script only works with a Git cloned source directory not an archived (zip file) release.

## Get the source using the command line (bash)
1. At the bash prompt switch to the parent directory where you want the source to be downloaded to, eg: `mkdir ~/working && cd ~/working`
2. Clone the source repo: `git clone https://github.com/programmingproject1-org/falseprofits.git && cd falseprofits`
3. Since the False Profits repo uses the Git Flow branching model you can checkout the most release version or a past version, use `git tag --list` to list all the versions, and `git checkout <tag>` if you want a specific version.
4. If you actually want to build the source you will need some additional 3rd-party libraries and tools (see [Get the build dependencies](Get-build-dependencies))
5. Refer to the platform-specific guides on how to build from source

## Git branching

False Profits app repo using the [Gitflow Workflow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow).

### git flow config

```ini
[gitflow "prefix"]
    feature = feature/
    bugfix = bugfix/
    release = release/
    hotfix = hotfix/
    support = support/
    versiontag = v
```