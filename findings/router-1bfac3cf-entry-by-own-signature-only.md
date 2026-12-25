---
id: router-1bfac3cf-entry-by-own-signature-only
format: 2
title: Bridge users lose relayed transfers if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a whitelisted relayer sends crossChainTransfer, so a user whose account takes real code cannot
  vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  name: router
  code: verified
  code_url: https://etherscan.io/address/0x1bfac3cf54dc6e4c6968b0231907559f15564be8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish relayed transfers before their account takes real code; only a whitelisted relayer
  sends them.
evidence_level: source
checks:
- id: fn
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  lines:
  - 1098
  - 1103
  has: function crossChainTransfer(cTransfer calldata ct,
  says: crossChainTransfer is the relayed transfer entry point
  for:
  - what
- id: wl
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  line: 1105
  has: require(_relayersWhitelist[msg.sender], "Sender is not whitelisted");
  says: only a whitelisted relayer can call crossChainTransfer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  lines:
  - 1093
  - 1095
  has: return _nonces[ct.sender] == ct.nonce && signer == ct.sender;
  says: verify requires the recovered signer to equal ct.sender
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  line: 860
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-2
  - what
- id: cmp
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  line: 1093
  has: )).recover(signature);
  says: verify recovers the signer from the signed transfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  lines:
  - 1115
  - 1122
  has: ct.amountFromSender));
  says: crossChainTransfer pulls tokens from the user's wallet by transferFrom
  for:
  - evidence-3
  - what
- id: ctor
  source: '0x1bfac3cf54dc6e4c6968b0231907559f15564be8'
  file: router.sol
  lines:
  - 1075
  - 1079
  has: _relayersWhitelist[msg.sender] = true;
  says: the deployer is whitelisted as a relayer
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bfac3cf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: router (cross-chain transfer router), verified source: users sign transfer orders; crossChainTransfer
    requires a whitelisted relayer, verify recovers the signer with ECDSA and requires it to equal ct.sender and
    the nonce; tokens stay in the user''s wallet. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only a
    whitelisted relayer sends crossChainTransfer, so a user whose account takes real code cannot vouch. Refuter
    agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: crossChainTransfer requires a whitelisted relayer and requires ecrecover to equal ct.sender; checks pass."
  claims: "44e8c1a984d1c06bf4a598c1096c55b8b73fc8fed02b19bb1577d655a2a5a780"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A whitelisted relayer sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "2eedfe27d207378719a30fc3bc8501ffb9693d6fe96330b3efa7071a346dc3de"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wl shows only a whitelisted relayer sends crossChainTransfer and nothing on the path pays it: no-vouch holds"
  claims: "2eedfe27d207378719a30fc3bc8501ffb9693d6fe96330b3efa7071a346dc3de"
related: []
---

## What happens

Users sign transfer orders that a whitelisted relayer submits. crossChainTransfer requires a whitelisted caller; verify recovers the signer with ECDSA and requires it to equal ct.sender. A user whose account takes real code cannot vouch and loses the transfer; tokens stay in its wallet.

## Evidence

- [crossChainTransfer](https://etherscan.io/address/0x1bfac3cf54dc6e4c6968b0231907559f15564be8#code) requires _relayersWhitelist[msg.sender] and calls verify on the signature.
- [verify](https://etherscan.io/address/0x1bfac3cf54dc6e4c6968b0231907559f15564be8#code) recovers the signer with ECDSA and returns nonce match && signer == ct.sender.
- [crossChainTransfer](https://etherscan.io/address/0x1bfac3cf54dc6e4c6968b0231907559f15564be8#code) pulls the user's tokens by transferFrom; the constructor whitelists the deployer.

## Reviewer notes

### Mechanism

crossChainTransfer requires _relayersWhitelist[msg.sender]; the constructor whitelists the deployer. It calls verify(ct, signature), which recovers signer = _hashTypedDataV4(...).recover(signature) (ECDSA.recover calls ecrecover) and returns _nonces[ct.sender] == ct.nonce && signer == ct.sender. On passing it increments _nonces[ct.sender], optionally applies a permit, pulls ct.amountFromSender from ct.sender to the contract by transferFrom, and calls the bridge with callDataBridge. Only a whitelisted relayer can send crossChainTransfer. It is paid nothing and supplies the bridge's ETH itself, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the user: crossChainTransfer requires _relayersWhitelist[msg.sender].
- Ruled out: Tokens stay in the user's wallet under its approval and move only when the transfer passes.
- Ruled out: State at the block: a fresh nonce and a whitelisted relayer are open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: a whitelisted relayer sends the call and is paid nothing, so it stays no-vouch.
