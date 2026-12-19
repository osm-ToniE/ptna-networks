#!/bin/bash

#
# set variables for analysis of network
#

PREFIX="DE-BY-MVV"

PTNA_TIMEZONE="Europe/Berlin"

# PTNA extract source is an alternative to using Overpass API: use planet extracts. This file has been filtered for relevant data (similar to '[~'route'~'(bus|tram|train|...') during planet handling
PTNA_EXTRACT_SOURCE="$PREFIX.osm.pbf"
# Relations as members of route_master/route relations cannot be extracted ("osmium extract") if they are outside the search area.
# ptna-routes.pl will report their IDs to STDERR (*.log), they can be retrieved from a larger file using "osmium getid"
PTNA_EXTRACT_GETIDS="bavaria"

# just in case that using the planet extract file failed
OVERPASS_QUERY="https://overpass-api.de/api/interpreter?data=[timeout:900];area[boundary=administrative][wikidata~'^(Q1726|Q10500|Q10544|Q10541|Q10539|Q10504|Q10497|Q10522|Q10502|Q4007|Q10526|Q10523|Q10507|Q10516|Q10518|Q3974|Q10475|Q10537|Q14805|Q10405)$'];(rel(area)[~'route'~'(bus|tram|train|subway|light_rail|trolleybus|ferry|monorail|aerialway|share_taxi|funicular)'];rel(br);rel[~'type'~'route'](r);)->.routes;(.routes;<<;rel(r.routes);way(r);node(w);way(r.routes);node(w);node(r.routes););out;"
# OVERPASS_QUERY="https://overpass-api.de/api/interpreter?data=[timeout:900];area[boundary=administrative][wikidata~'^(Q1726|Q10500|Q10544|Q10541|Q10539|Q10504|Q10497|Q10522|Q10502|Q4007|Q10526|Q10523|Q10507|Q10516|Q10518|Q3974|Q10475|Q10537)$'];(rel(area)[~'route'~'(bus|tram|train|subway|light_rail|trolleybus|ferry|monorail|aerialway|share_taxi|funicular)'];rel(br);rel[~'type'~'route'](r);)->.routes;(.routes;<<;rel(r.routes);way(r);node(w);way(r.routes);node(w);node(r.routes););out;"
NETWORK_LONG="Münchner VerkehrsVerbund|Münchner Verkehrs- und Tarifverbund|Ostallgäuer Verkehrsgemeinschaft|Münchner Linien|Linientaxi Grünwald|Lufthansa Express Bus|Bürgerbus Gauting|Bürgerbus Oberbiberg|Stadtbus Dorfen|Freisinger Parkhaus und Verkehrs-GmbH|Ortsverkehr Markt Glonn|Waakirchner Bürgerbus|Bürgerbus Waakirchen"
# NETWORK_LONG="Münchner VerkehrsVerbund|Münchner Verkehrs- und Tarifverbund|Münchner Linien|Linientaxi Grünwald|Lufthansa Express Bus|Bürgerbus Gauting|Bürgerbus Oberbiberg|Stadtbus Dorfen|Freisinger Parkhaus und Verkehrs-GmbH|Ortsverkehr Markt Glonn|Waakirchner Bürgerbus|Bürgerbus Waakirchen"
NETWORK_SHORT="MVV"

ANALYSIS_PAGE="München/Transportation/Analyse"
ANALYSIS_TALK="Talk:München/Transportation/Analyse"
WIKI_ROUTES_PAGE="München/Transportation/MVV-Linien-gesamt"

ANALYSIS_OPTIONS="--timezone=$PTNA_TIMEZONE --language=de --positive-notes --check-gtfs --link-gtfs --gtfs-feed=$PREFIX --show-gtfs --max-error=10 --check-access --check-dates --check-way-type --check-service-type --check-name-relaxed --check-from-to=relaxed --check-via=relaxed --check-stop-position --check-sequence --check-version --check-osm-separator --check-motorway-link --check-route-ref --check-way-type --check-service-type --multiple-ref-type-entries=analyze --coloured-sketchline --expect-network-long --relaxed-begin-end-for=train,subway,light_rail,monorail,tram"

# --show-gtfs
# --check-bus-stop
# --positive-notes
# --expect-network-short
# --expect-network-short-for=
# --expect-network-long-for=

#
# extensions to support ptna-www and PHP in results/xx/index.php files by code in ptna-network.sh (section: upload results)
#
# Name + Link to Analysis Result Page on server
# automatically build by PHP script

# Name + Link to Overpass-Turbo call to show area on map
PTNA_WWW_REGION_NAME="Region München"
# PTNA_WWW_REGION_LINK="https://overpass-turbo.eu/map.html?Q=%5Bout%3Ajson%5D%5Btimeout%3A25%5D%3B(relation%5Bboundary%3Dadministrative%5D%5Bwikidata~'^(Q1726|Q10500|Q10544|Q10541|Q10539|Q10504|Q10497|Q10522|Q10502|Q4007|Q10526|Q10523|Q10507|Q10516|Q10518|Q3974|Q10475|Q10537)$'%5D%3B)%3Bout%20body%3B%3E%3Bout%20skel%20qt%3B"
PTNA_WWW_REGION_LINK="https://overpass-turbo.eu/map.html?Q=%5Bout%3Ajson%5D%5Btimeout%3A25%5D%3B(relation%5Bboundary%3Dadministrative%5D%5Bwikidata~'^(Q1726|Q10500|Q10544|Q10541|Q10539|Q10504|Q10497|Q10522|Q10502|Q4007|Q10526|Q10523|Q10507|Q10516|Q10518|Q3974|Q10475|Q10537|Q14805|Q10405)$'%5D%3B)%3Bout%20body%3B%3E%3Bout%20skel%20qt%3B"

# Name + Link to the network provider / transport association
PTNA_WWW_NETWORK_NAME="Münchner VerkehrsVerbund;Stadt-, Orts- und Bürgerbusse"
PTNA_WWW_NETWORK_LINK="https://www.mvv-muenchen.de/;"

# Date and Time of last analysis in UTC and Local Time format
# automatically build by PHP script

# Date and Time of latest changes in UTC and Local Time format
# automatically build by PHP script

# Name + Link to discussion / documentation page (usually in OSM Wiki)
PTNA_WWW_DISCUSSION_NAME="Diskussion"
PTNA_WWW_DISCUSSION_LINK="https://wiki.openstreetmap.org/wiki/$ANALYSIS_TALK"

# Name + Link to list of expected public ransport routes page (usually in OSM Wiki but can als be on GitHub)
PTNA_WWW_ROUTES_NAME="MVV Linien"
PTNA_WWW_ROUTES_LINK="https://wiki.openstreetmap.org/wiki/$WIKI_ROUTES_PAGE"
