# role_definition_name in role_assignments changed from a single role to a list, which changed the instance
# keys of azurerm_role_assignment.zr_acr. These blocks keep the existing prod and sbox assignments in state
# under their new keys, so they are not destroyed and recreated. Blocks for keys that are not in an
# environment's state are ignored. Remove this file once prod and sbox have been applied.

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-jenkins-ptl-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-jenkins-ptl-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-demo-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ithc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-perftest-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ptl-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-demo-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-ithc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-test-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-hmctssbox-identity-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-hmctssbox-identity-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-renovate-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-renovate-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-aat-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-demo-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ithc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-perftest-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-preview-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ptl-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ptl-intsvc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-intsvc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-demo-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ithc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptl-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptlsbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-test-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptl-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptlsbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-demo-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ithc-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-prod-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-test-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-hmctssbox-identity-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-hmctssbox-identity-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-aks-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-aks-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-ptlsbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-cftptl-intsvc-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-cftptl-intsvc-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-ptl-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-sbox-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-dev-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-stg-mi-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-preview-01-aks-agentpool-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-preview-01-aks-agentpool-pull-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptl-mi-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptl-mi-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-azure-devops-prod1-contributor"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-azure-devops-prod1-contributor-contributor"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptlsbox-build-only-acr-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptlsbox-build-only-acr-pull-acrpull"]
}
