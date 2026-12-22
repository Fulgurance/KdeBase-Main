class Target < ISM::Software

    def prepare
        @buildDirectory = true
        @buildDirectoryNames["MainBuild5"] = "mainBuild5"
        super
    end

    def configure
        super

        if option(name: "Qt5")
            runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr        \
                                        -DCMAKE_INSTALL_LIBEXECDIR=libexec  \
                                        -DCMAKE_PREFIX_PATH=/usr            \
                                        -DCMAKE_SKIP_INSTALL_RPATH=ON       \
                                        -DCMAKE_BUILD_TYPE=Release          \
                                        -DBUILD_TESTING=OFF                 \
                                        -DQT_MAJOR_VERSION=5                \
                                        -Wno-dev                            \
                                        ..",
                            path:       buildPath(entry: "MainBuild5"))
        end

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr        \
                                    -DCMAKE_INSTALL_LIBEXECDIR=libexec  \
                                    -DCMAKE_PREFIX_PATH=/usr            \
                                    -DCMAKE_SKIP_INSTALL_RPATH=ON       \
                                    -DCMAKE_BUILD_TYPE=Release          \
                                    -DBUILD_TESTING=OFF                 \
                                    -DQT_MAJOR_VERSION=6                \
                                    -Wno-dev                            \
                                    ..",
                        path:       buildPath)
    end

    def build
        super

        if option(name: "Qt5")
            runMakeCommand(path: buildPath(entry: "MainBuild5"))
        end

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        if option(name: "Qt5")
            runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath(entry: "MainBuild5"))
        end

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
