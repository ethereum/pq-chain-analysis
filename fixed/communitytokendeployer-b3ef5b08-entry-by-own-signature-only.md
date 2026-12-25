---
id: communitytokendeployer-b3ef5b08-entry-by-own-signature-only
format: 2
title: Community accounts whose accounts take real code cannot deploy tokens here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a community with real code; the deployer sends and loses the deployment, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  name: CommunityTokenDeployer
  code: verified
  code_url: https://etherscan.io/address/0xb3ef5b0825d5f665be14394eea41e684ce96a4c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0678a4cdc6ce23766a1fadeec431fdb48c08441e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell communities to finish deploying their tokens here before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: deploy
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: contracts/CommunityTokenDeployer.sol
  line: 122
  has: function deploy(
  says: deploy is external and takes the signature
  for:
  - evidence-2
  - justification
  - what
- id: deployer
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: contracts/CommunityTokenDeployer.sol
  line: 135
  has: if (_signature.deployer != msg.sender) {
  says: deploy requires the named deployer to be the caller
  for:
  - evidence-2
  - justification
  - what
- id: verify
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: contracts/CommunityTokenDeployer.sol
  lines:
  - 228
  - 232
  has: return signature.signer == digest.recover(signature.v, signature.r, signature.s);
  says: verifySignature recovers the signer and requires it to equal signature.signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover
  for:
  - action
  - evidence-1
  - what
- id: revert
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery reverts with invalid signature
  for:
  - notes
- id: create
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: contracts/CommunityTokenDeployer.sol
  lines:
  - 147
  - 160
  has: ITokenFactory(ownerTokenFactory).create(
  says: deploy creates the owner and master tokens and registers the signer
  for:
  - evidence-3
- id: register
  source: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  file: contracts/CommunityTokenDeployer.sol
  line: 159
  has: IAddressRegistry(deploymentRegistry).addEntry(_signature.signer, ownerToken);
  says: deploy registers the signer's entry
  for:
  - evidence-3
- id: no-1271
  selector: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  is: contract
  bytes: 6882
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb3ef5b0825d5f665be14394eea41e684ce96a4c5'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 15 recoveries on this code, the last at block 25,654,823
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3ef5b08, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CommunityTokenDeployer 0xb3ef5b08: deploy (contracts/CommunityTokenDeployer.sol 122-161) is external,
    requires _signature.deployer == msg.sender (135-137) and checks _verifySignature (143-145); _verifySignature
    (228-232) requires signature.signer == digest.recover(signature.v, signature.r, signature.s) (231), and ECDSA.recover
    (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol 151-155, ecrecover 139) reverts on an empty
    answer (141, 26-27). Passing creates the owner and master tokens (147-157) and adds the signer''s entry (159).
    PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a community account whose account
    takes real code cannot deploy its tokens; the named deployer sends deploy and the signer''s account is never
    called before the check, so the signer cannot vouch; unfixed: no-vouch (lead ruling #4197). No ERC-1271 path;
    contract holds 0 ETH. Refuter r-b3ef5b08 agreed; draft and refute written in the reader session (subagent quota
    unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: deploy requires the named deployer as caller and recovers the signer with ECDSA against signature.signer, creates the tokens and registers the entry, there is no ERC-1271 path, and 0 ETH is held."
  claims: "98566c25e3b56307f16d29109573f71f8578a85d53e00ddad7f7922b5ebf4d45"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the deployer sends the call and loses the deployment when the community's signature fails, so it calls the community's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The deployer sends the call and loses the deployment if the community's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "45d9496969b64f0295d1b772ab68cf9999b6c9709f5906ee3f20c2b9e02cab6c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deployer shows the named deployer must be the caller and loses the deployment when the community's signature fails, so it calls that wallet first: covered"
  claims: "45d9496969b64f0295d1b772ab68cf9999b6c9709f5906ee3f20c2b9e02cab6c"
related: []
---

## What happens

deploy creates a community's token pair when the deployer named in the signature sends it and ECDSA recovers the community's account. The deployer sends the call and loses the deployment if that signature fails, so it can call the community's wallet first, which vouches.

## Evidence

- [CommunityTokenDeployer.sol](https://etherscan.io/address/0xb3ef5b0825d5f665be14394eea41e684ce96a4c5#code) recovers the signer from the deployment signature with ECDSA and requires it to equal signature.signer; no ERC-1271 path.
- [deploy](https://etherscan.io/address/0xb3ef5b0825d5f665be14394eea41e684ce96a4c5#code) requires the named deployer to be the caller, so a signer other than the deployer is not the caller.
- [deploy](https://etherscan.io/address/0xb3ef5b0825d5f665be14394eea41e684ce96a4c5#code) creates the owner and master tokens and registers the signer's entry after the signature check.

## Reviewer notes

### Mechanism

CommunityTokenDeployer.sol: deploy (122-161) is external. It rejects a zero signer or empty key (131-133), requires _signature.deployer == msg.sender (135-137), rejects a signer already in the registry (139-141), and checks _verifySignature (143-145). _verifySignature (228-232) hashes the EIP-712 DeploymentSignature and requires signature.signer == digest.recover(signature.v, signature.r, signature.s) (231); ECDSA.recover (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol 151-155) calls ecrecover (139) and an empty answer reverts with invalid signature (141, 26-27). Neither ERC-1271 selector is in the runtime code. Passing creates the owner and master tokens (147-157) and adds the signer's entry to the registry (159). The deployer sends the call and loses the deployment when the community's signature fails, so it can call the community's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 15 recoveries on this code, the last at block 25,654,823.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for community accounts with real code: the runtime code has neither isValidSignature selector and _verifySignature recovers with ECDSA only.
- Ruled out: a direct call for the community account: deploy is the only function that deploys tokens and it requires the signature (143-145).
- Ruled out: the signer is the caller: deploy requires the named deployer to be msg.sender (135-137), so a deployer other than the community account sends.
- Ruled out: the signer is called first: deploy checks the signature (143) before creating any token (147-157) and never calls the signer's account.
- Ruled out: a fixed or tight gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol 139).
- Ruled out: a closed path: the contract is not a proxy and the census records 15 recoveries, the last at block 25,654,823.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
