class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr            \
                                    -DCMAKE_INSTALL_LIBEXECDIR=libexec      \
                                    -DCMAKE_PREFIX_PATH=/usr                \
                                    -DCMAKE_SKIP_INSTALL_RPATH=ON           \
                                    -DCMAKE_BUILD_TYPE=Release              \
                                    -DBUILD_TESTING=OFF                     \
                                    -DPython_EXECUTABLE=\"#{get(variable: "PYTHON")}\" \
                                    -DBINARY_ICONS_RESOURCE=ON              \
                                    -DSKIP_INSTALL_ICONS=OFF                \
                                    -Wno-dev                                \
                                    ..",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
