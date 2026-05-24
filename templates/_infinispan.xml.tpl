{{- define "infinispan.xml" -}}
<infinispan
      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
      xsi:schemaLocation="urn:infinispan:config:16.1 https://infinispan.org/schemas/infinispan-config-16.1.xsd
                            urn:infinispan:server:16.1 https://infinispan.org/schemas/infinispan-server-16.1.xsd"
      xmlns="urn:infinispan:config:16.1"
      xmlns:server="urn:infinispan:server:16.1">

   <cache-container name="default" statistics="true">
      <transport cluster="${infinispan.cluster.name:cluster}" stack="${infinispan.cluster.stack:tcp}" node-name="${infinispan.node.name:}" server:security-realm="cluster-transport"/>
      <security>
         <authorization/>
      </security>
      <replicated-cache name="mycache" segments="4" mode="SYNC" statistics="true">
         <encoding media-type="text/plain"/>
         <expiration lifespan="300s" max-idle="1s" />
         <memory max-count="100"
                  when-full="REMOVE"/>
      </replicated-cache>
   </cache-container>

   <server xmlns="urn:infinispan:server:16.1">
      <interfaces>
         <interface name="public">
            <inet-address value="${infinispan.bind.address:127.0.0.1}"/>
         </interface>
      </interfaces>

      <socket-bindings default-interface="public" port-offset="${infinispan.socket.binding.port-offset:0}">
         <socket-binding name="default" port="${infinispan.bind.port:11222}"/>
      </socket-bindings>

      <security>
         <security-realms>
            <security-realm name="default">
              <server-identities>
                  <ssl>
                     <keystore path="certs/keystore.p12"
                              relative-to="infinispan.server.config.path"
                              password="password" 
                              alias="server" />
                  </ssl>
               </server-identities>
               <properties-realm/>
            </security-realm>

            <security-realm name="cluster-transport">
               <server-identities>
                  <ssl>
                     <keystore path="certs/keystore.p12"
                              relative-to="infinispan.server.config.path"
                              password="password" 
                              alias="server" />
                  </ssl>
            </server-identities>
            </security-realm>
         </security-realms>
      </security>

      <endpoints socket-binding="default" security-realm="default" />
   </server>
</infinispan>
{{- end }}