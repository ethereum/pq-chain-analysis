---
id: qrcs-7591c985-sender-gas-limits
format: 2
title: Monthly card claims sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real claim fails under the change only on the gas limit its sender chose; the contract fixes no
  gas amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7591c9855cbd54fea59252f8ba6cdfde06afab36'
  name: QRCs
  code: verified
  code_url: https://etherscan.io/address/0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d#code
  proxy_of: '0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d'
  copies: 2
  family: eb5c95dd007ac250c8a61e09f96398ec
  upgradeable: 'yes'
  admin: '0x0a0a2b62f8d2bc0f3cc04591a062978516d18c51'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1226
impact: liveness
action: Re-estimate the gas limit of claimMonthly transactions under EIP-8151, leaving margin for the dearer signature
  check.
evidence_level: executed
checks:
- id: src-recover
  source: '0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d'
  file: src/QRCs.sol
  lines:
  - 249
  - 251
  has: if (ECDSA.recover(messageHash, signature) != claimSigner) revert InvalidSignature();
  says: claimMonthly recovers the signer of (buyer, card id) and reverts unless it is the stored claim signer
  for:
  - evidence-1
  - what
- id: src-mint
  source: '0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d'
  file: src/QRCs.sol
  lines:
  - 241
  - 253
  has: if (msg.value != monthlyCardPrice) revert IncorrectPayment();
  says: the buyer pays the monthly price and the card is minted after the signature check
  for:
  - what
- id: src-ecrecover
  source: '0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin, which forwards all remaining gas to the precompile
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x7591c9855cbd54fea59252f8ba6cdfde06afab36'
  fn: claimSigner()(address)
  is: '0x3e74852e08e8009363725ed418ee3bb1e8cb143c'
  says: the stored claim signer at the block is the address the real claims recover
  for:
  - evidence-1
  - what
- id: tx
  tx: '0xc5469989fbbb967771f633eb1c79535df39baa4c696dff25f1ad911ca169945d'
  to: '0x7591c9855cbd54fea59252f8ba6cdfde06afab36'
  ok: true
  says: a real claimMonthly transaction to this address succeeded
  for:
  - evidence-2
  - justification
  - what
- id: replay-today
  replay: '0xc5469989fbbb967771f633eb1c79535df39baa4c696dff25f1ad911ca169945d'
  run: today
  ok: true
  says: the replay without the change reproduces the success
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xc5469989fbbb967771f633eb1c79535df39baa4c696dff25f1ad911ca169945d'
  run: eip8151
  ok: false
  says: the same transaction with its own gas limit reverts under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3e74852e08e8009363725ed418ee3bb1e8cb143c'
  is: empty
  says: the claim signer has no code, so the failure is not the signer's code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7591c985, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: QRCs proxy: claimMonthly recovers the claim signer with ecrecover; a real claim reverts under
    EIP-8151 at its sender''s 81,514 gas limit (77,941 used today); no gas fixed in code, upgradeable by a live
    owner. PQ-18 LOW candidate until a more-gas replay exists. The rotate-signer notice is already its own card.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source shows claimMonthly recovers the claim signer with ecrecover and fixes no gas; the replay record shows the claim passes today and reverts under EIP-8151 at its sender's limit. Candidate pending a more-gas run; PQ-18 LOW fits (sender's gas limit). Trace refused by the gateway; replays cover it."
  claims: "7753062f40746eab1a52081e9e97d77f459a88b803e682c8e459c4edbef6e02e"
related: []
---

## What happens

The contract mints this month's card to a buyer who pays the price and shows the claim signer's ECDSA signature. A real claim that succeeds today reverts when replayed under EIP-8151 with the gas limit its sender gave, because the signature check costs more.

## Evidence

- [claimMonthly](https://etherscan.io/address/0xdda7cca35093cc4793c9dbec3aa29c3d83ac247d#code) recovers the claim signer from the buyer's signature and rejects any other address.
- [A claim in block 26,350,012](https://etherscan.io/tx/0xc5469989fbbb967771f633eb1c79535df39baa4c696dff25f1ad911ca169945d) succeeds as sent and reverts when replayed under EIP-8151.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of QRCs. claimMonthly (QRCs.sol lines 241-258) checks the fee recipient, the price and that the buyer has no card yet, hashes (msg.sender, monthlyCardId) as an eth-signed message, recovers it with OpenZeppelin ECDSA (ecrecover at ECDSA.sol line 190, a Solidity builtin that forwards all remaining gas), requires the result to equal the stored claimSigner, mints the card and forwards the payment to feeRecipient. No gas amount is fixed in the code. The cited claim (gas limit 81,514, used 77,941 today) reverts in the study's EIP-8151 replay after using 80,706 gas; the eip8151_signer_delegated run gives the same result. The 808 gas left is about 1/64 of what the proxy forwarded, which is consistent with the implementation running out of gas while the proxy keeps 1/64 and reverts; no trace was read to confirm it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin (ECDSA.sol line 190), which forwards all remaining gas; the scan found no gas constant for the recovery.
- Ruled out: a signer with code: the claim signer 0x3e74852e08e8009363725ed418ee3bb1e8cb143c has no code at the block, and the replay with the signer delegated fails the same way as the plain EIP-8151 run.
- Ruled out: a related migration notice: claimSigner is a stored key the owner can replace with setClaimSigner (lines 467-472); that is a separate notice for the claim signer, not this gas issue.
- Ruled out: the second address running this code is a separate row; this card is about this proxy only.

### Questions

- The dossier has no replay of the cited claim with more gas (run eip8151_more_gas); does it succeed under EIP-8151 with a higher gas limit, and by how much more gas than today?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
