# role_definition_name in role_assignments changed from a single role to a list, which changed the instance
# keys of azurerm_role_assignment.zr_acr. These blocks keep the existing prod and sbox assignments in state
# under their new keys, so they are not destroyed and recreated. Blocks for keys that are not in an
# environment's state are ignored. Remove this file once prod and sbox have been applied.

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-b2a1773c-a5ae-48b5-b5fa-95b0e05eee05-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-7bde62e7-b39f-487c-95c9-b4c794fdbb96-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-jenkins-ptl-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-7ef3b6ce-3974-41ab-8512-c3ef4bb8ae01-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-14b22215-46e6-48a9-8681-e8cefe66236a-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-14b22215-46e6-48a9-8681-e8cefe66236a-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-75141362-5195-42fb-83f1-69225bb5250b-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-22349922-a968-43b8-b5a5-1da0e57504c2-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-531d44e7-5fe6-40cb-a390-ae1f36a23878-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-a289f989-29fd-46c0-a590-d4bb2be50d39-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-a289f989-29fd-46c0-a590-d4bb2be50d39-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-c860eaa0-74be-4731-8370-db94c5fdad81-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-ca6d5085-485a-417d-8480-c3cefa29df31-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-ab5aee91-f489-4532-933b-cbf5077b7020-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-d4271678-056e-4a35-8388-cbec28e84916-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-d4271678-056e-4a35-8388-cbec28e84916-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-abd08e6b-a3f9-4e29-aa71-60937b7cc66f-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-b7167d08-1908-410f-9f0d-ebfb93d248c9-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-df14f052-7865-49c6-b6f9-13e123dd8b66-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-df14f052-7865-49c6-b6f9-13e123dd8b66-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-f6a4bf80-9fc3-41de-b81f-558d542452ad-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-hmctssbox-identity-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-7dee46ea-9b5b-4ce0-893d-56bd3619e270-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-renovate-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-b3b7ba91-dadc-40ca-831a-a3d5adeb367c-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-9a2e3549-c5aa-4f7b-bcf8-1e1b3baf864c-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-a16e4c77-50e4-467f-9a3f-6b5f809b271d-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-fcf1fd52-1e62-4827-b8f7-7088bc9dd488-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-396e0bf7-3416-4f89-b2f3-a2dfc9c53fa2-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-916381c3-3565-4fa9-80bc-1e7754942106-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-718712f6-94f0-4014-b7f7-c8a0ce967894-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ptl-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-8670dd40-c5ab-4877-bdb3-64e4e1ade6b9-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-47029ea9-8c0b-48e7-a2dc-ae43f2ba1833-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-ff47ab8f-e4d9-48f2-ad31-af5933824849-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-dfc37f08-e9ba-4280-8e4c-e3602b1bd7fe-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-0290b7bc-4fb8-4d25-8b0c-dd1bcc861eba-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-0cb0dcdc-fa2a-43f5-96bc-eef77860786e-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-c042eb86-ae96-41ff-9bc3-d71245c60e6d-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-5182e7fb-b123-4c1d-8920-3571a9b09db8-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-fa435025-9f89-420e-9c40-e78618734329-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cd788c7e-1615-4f4c-92cd-f72c52d1c3ce-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-da1811ab-7eb9-4dbb-92eb-ad0e2e475ffe-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-6c5fded7-1350-4d99-b404-8f57d0025643-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-6cc10170-e033-4e13-ba3c-0d3fff52d182-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-9fa9a7a7-f4d8-4731-9dca-2dd264836bf9-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-6ad917c2-3739-4b6d-98b6-d9f45462f440-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-6bb25098-e061-48d9-9b30-8c3743f74dca-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-1f42d5fd-e934-43b3-b55c-cdb2e7cf44eb-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-b24bca5d-656e-4285-85a9-f69dd718a17e-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-ba206872-8722-4375-bf4d-a28c39dff414-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-7a6762ce-8a4f-4496-b7e5-08ea2f55bbc4-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-434dc02a-5353-4ccc-9f26-c8bbf2105e7f-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-fd657beb-8e34-42f2-9cc7-f9016a065849-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aa4fdc35-0cfd-4db0-a5b4-d17d0f4bf06a-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-be335440-0f13-4e3d-80c6-c5164257f0d9-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-4a8907ff-bf6f-4b5d-92d0-4a95e6882ef6-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-58308c21-1a57-49eb-b2ba-f9507083425f-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-2bdafbb5-961b-4f0f-9de2-0e3a1f1ef8f5-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-b5e9c5f4-9d7a-4156-a820-412fb3ac8c38-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-hmctssbox-identity-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-7dee46ea-9b5b-4ce0-893d-56bd3619e270-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-ff47ab8f-e4d9-48f2-ad31-af5933824849-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-ba206872-8722-4375-bf4d-a28c39dff414-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-e97a1e1d-0ae8-48b4-ae3a-49f8cdb44bfb-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-5356a0e7-324e-4efa-970b-4b4aec3f0ba3-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-c445bc65-3550-421e-af0e-5ab8e8a06a79-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-e97a1e1d-0ae8-48b4-ae3a-49f8cdb44bfb-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-c445bc65-3550-421e-af0e-5ab8e8a06a79-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-cftptl-intsvc-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-ca6d5085-485a-417d-8480-c3cefa29df31-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-7a6762ce-8a4f-4496-b7e5-08ea2f55bbc4-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-fd657beb-8e34-42f2-9cc7-f9016a065849-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aa4fdc35-0cfd-4db0-a5b4-d17d0f4bf06a-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-be335440-0f13-4e3d-80c6-c5164257f0d9-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-preview-01-aks-agentpool-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-f9778736-862f-4ea7-8ef5-9d15ae8f1743-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptl-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-7ef3b6ce-3974-41ab-8512-c3ef4bb8ae01-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-azure-devops-prod1-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-0efd358e-36f0-4524-b90a-43247cccebf5-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-b2a1773c-a5ae-48b5-b5fa-95b0e05eee05-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-7bde62e7-b39f-487c-95c9-b4c794fdbb96-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptlsbox-build-only-acr-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-446d9962-16af-444c-b72e-ce0f5a99999e-acrpull"]
}
