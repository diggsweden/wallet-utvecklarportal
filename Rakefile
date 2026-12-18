# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: EUPL-1.2

desc "Generate diagrams from Mermaid files"
task :diagrams do
  require 'fileutils'
  require 'tmpdir'
  
  mermaid_dir = '_mermaid'
  output_dir = 'assets/images/diagrams'
  
  FileUtils.mkdir_p(output_dir)

  # Single source of truth for colours: the $variables in style.scss.
  # config/mermaid.config.json refers to them as "$name" placeholders.
  scss_vars = File.read('assets/css/style.scss').scan(/^\$([\w-]+):\s*(#\h{6})/).to_h
  config = File.read('config/mermaid.config.json')
  scss_vars.keys.sort_by { |name| -name.length }.each do |name|
    config = config.gsub("$#{name}", scss_vars[name])
  end
  config_file = File.join(Dir.tmpdir, 'mermaid.config.generated.json')
  File.write(config_file, config)
  background = scss_vars.fetch('bg-sand')

  # Make the headless Chrome used by mmdc find Inter without a system-wide install:
  # a private fontconfig that adds _mermaid/fonts on top of the system configuration.
  fonts_conf = File.join(Dir.tmpdir, 'mermaid-fonts.conf')
  File.write(fonts_conf, <<~XML)
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
    <fontconfig>
      <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
      <dir>#{File.expand_path('_mermaid/fonts')}</dir>
      <cachedir>#{File.join(Dir.tmpdir, 'mermaid-fontconfig-cache')}</cachedir>
    </fontconfig>
  XML
  ENV['FONTCONFIG_FILE'] = fonts_conf
  
  Dir.glob("#{mermaid_dir}/*.mmd").each do |mmd_file|
    output_file = File.join(output_dir, File.basename(mmd_file, '.mmd') + '.png')
    sh "npx mmdc -p puppeteer.json -c #{config_file} -b '#{background}' -i #{mmd_file} -o #{output_file} --scale 3"
  end

  puts "Generated #{Dir.glob("#{output_dir}/*.png").length} diagrams"
end

desc "Default task: generate diagrams"
task default: [:diagrams]
