# role_assignments changed from one role per entry to a list of roles per principal, which changed the
# instance keys of azurerm_role_assignment.zr_acr. These blocks keep the existing prod and sbox assignments
# in state under their new keys, so they are not destroyed and recreated. Blocks for keys that are not in
# an environment's state are ignored. Remove this file once prod and sbox have been applied.

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-developers"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-developers-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-aat-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-demo-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ithc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-perftest-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-preview-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-jenkins-ptl-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-demo-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-ithc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-jenkins-test-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-hmctssbox-identity-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-hmctssbox-identity-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-renovate-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-renovate-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-aat-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-aat-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-demo-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ithc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-perftest-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-perftest-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-preview-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-preview-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ptl-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-ptl-intsvc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-intsvc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-intsvc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-cft-aks-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-courtstranscribe-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-batch-transcription-frontend-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-demo-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ithc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptl-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-ptlsbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-test-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-sds-aks-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptl-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ptlsbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-demo-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-demo-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ithc-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-ithc-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-prod-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-prod-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-test-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctsprod-aks-kubelet-test-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-aks-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-aks-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-aks-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-jenkins-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-ptlsbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-ptlsbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-sds-jenkins-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-ptl-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-ptl-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-sbox-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-sbox-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-dev-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-dev-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-stg-mi-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-aks-kubelet-stg-mi-acrpull"]
}

moved {
  from = azurerm_role_assignment.zr_acr["hmctssbox-cft-preview-01-aks-agentpool-pull"]
  to   = azurerm_role_assignment.zr_acr["hmctssbox-cft-preview-01-aks-agentpool-acrpull"]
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
  to   = azurerm_role_assignment.zr_acr["hmctssbox-jenkins-ptlsbox-build-only-acrpull"]
}
