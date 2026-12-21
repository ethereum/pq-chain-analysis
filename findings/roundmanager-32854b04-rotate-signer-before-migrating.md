---
id: roundmanager-32854b04-rotate-signer-before-migrating
format: 2
title: New rounds stop for an authority officer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing officer moves its account to real code; a new round can name another officer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  name: RoundManager
  project: metalex
  code: verified
  code_url: https://etherscan.io/address/0x090703278cf61533b96be0b461941a22f74699d7#code
  proxy_of: '0x090703278cf61533b96be0b461941a22f74699d7'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new officer for future rounds before the current signing officer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: team
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  line: 33
  has: MetaLeX Labs, Inc.
  says: the verified source names the team, MetaLeX Labs, Inc.
  for:
  - project
- id: corp-name
  call: '0xe7216d30e84cdf067b08e1a41ded4ef60de31023'
  fn: cyberCORPName()(string)
  is: MetaLeX Labs, Inc.
  says: the CyberCorp names itself MetaLeX Labs, Inc.
  for:
  - project
- id: owner-role
  call: '0x0f9f973c42b7e135384f5766f258e8194645d106'
  fn: userRoles(address)(uint256)
  args:
  - '0xe7216d30e84cdf067b08e1a41ded4ef60de31023'
  is: '200'
  says: the CyberCorp holds role 200 in the auth contract, above OWNER_ROLE (99), so the owner-gated round creation
    can be called
  for:
  - action
  - justification
  - what
- id: create
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  lines:
  - 162
  - 167
  has: _validateRound(roundDraft, certData.length);
  says: createRound is owner-gated and validates the round draft
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create2
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  lines:
  - 174
  - 179
  has: _validateRound(roundDraft, certPrinters.length);
  says: createRoundWithPrinters validates the round draft the same way
  for:
  - what
- id: validate
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  lines:
  - 211
  - 229
  has: roundDraft.escrowedSignature )) revert InvalidEscrowedSignature();
  says: _validateRound reverts InvalidEscrowedSignature when verifyEscrowedSignature fails
  for:
  - evidence-1
  - what
- id: officer-draft
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  line: 212
  has: roundDraft.authorityOfficer,
  says: the expected signer is the officer named in the round draft
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-src
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/storage/RoundManagerStorage.sol
  lines:
  - 632
  - 655
  has: return EIP712Lib.verifySignature(EIP712_NAME, EIP712_VERSION, address(this), signer, structHash, signature);
  says: verifyEscrowedSignature builds the EIP-712 struct from the round terms and passes the officer as signer
  for:
  - what
- id: recover
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/libs/EIP712Lib.sol
  line: 87
  has: return digest.recover(signature) == signer;
  says: the recovered address is compared with the officer named in the draft, with no ERC-1271 fallback
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: zero
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty recovery, which EIP-8151 returns for real code, is an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 174
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on that invalid signature
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x090703278cf61533b96be0b461941a22f74699d7'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271-legacy
  bytecode: '0x090703278cf61533b96be0b461941a22f74699d7'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: lib-no1271
  bytecode: '0x985546c0e5f4d94fd4580a15fa13a991151c3525'
  has: 1626ba7e
  absent: true
  says: the linked recovery library has no ERC-1271 selector
  for:
  - what
- id: library
  bytecode: '0x090703278cf61533b96be0b461941a22f74699d7'
  has: 985546c0e5f4d94fd4580a15fa13a991151c3525
  says: the implementation's runtime carries the linked RoundManagerStorage library
  for:
  - evidence-3
- id: lib-ecrecover
  bytecode: '0x985546c0e5f4d94fd4580a15fa13a991151c3525'
  has: 60015afa
  says: the linked library staticcalls ecrecover with all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - evidence-3
  - what
- id: lib-typehash
  bytecode: '0x985546c0e5f4d94fd4580a15fa13a991151c3525'
  has: c319e7e6110860f8210e6b61b65d0b638517be3718317c0e6363224e05b4b9ba
  says: the deployed library carries the escrowed-signature EIP-712 type hash
  for:
  - evidence-3
- id: proxy-impl
  storage: '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x090703278cf61533b96be0b461941a22f74699d7'
  says: the proxy's EIP-1967 implementation slot names the RoundManager implementation
  for:
  - notes
- id: initialized
  storage: '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '1'
  says: 'the proxy''s Initializable storage is set (version 1): the contract is initialized'
  for:
  - notes
- id: corp
  call: '0xe7216d30e84cdf067b08e1a41ded4ef60de31023'
  fn: roundManager()(address)
  is: '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  says: the CyberCorp names this proxy as its round manager
  for:
  - notes
- id: version
  call: '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  fn: DEPLOY_VERSION()(string)
  is: '5'
  says: the proxy answers as round manager version 5
  for:
  - notes
- id: refimpl
  call: '0xc9d5d0dedd124f9351e5880469f25ab41869aeb9'
  fn: getRefImplementation()(address)
  is: '0x090703278cf61533b96be0b461941a22f74699d7'
  says: the upgrade factory's reference implementation is the code this proxy runs
  for:
  - notes
- id: upgrade-hook
  source: '0x090703278cf61533b96be0b461941a22f74699d7'
  file: src/RoundManager.sol
  lines:
  - 583
  - 589
  has: function _authorizeUpgrade(
  says: the UUPS upgrade hook is owner-gated and accepts only the factory's reference implementation
  for:
  - notes
- id: upgrade-sel
  selector: '0x090703278cf61533b96be0b461941a22f74699d7'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation exposes the UUPS upgrade entry
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32854b045da2d7c23c6d90bea66fa114e13b7c66'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: registry
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 692
  - 750
  has: function signContractWithEscrow(
  says: the registry function RoundManager calls with the officer's signature exists
  for:
  - what
- id: registry-record
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 739
  - 745
  has: agreementData.signedAt[escrowSigner] = timestamp;
  says: signContractWithEscrow records the officer as signed; its body (lines 699-750) recovers no signature
  for:
  - what
- id: registry-void
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 763
  - 773
  has: if(msg.sender != agreementData.finalizer)
  says: voidContractFor skips the signature check when the agreement's finalizer (the RoundManager) calls
  for:
  - what
- id: cert-store
  source: '0x4254de7dfb906e068d685b5e806f392438ae91ad'
  file: src/LedgerEntryToken.sol
  lines:
  - 237
  - 245
  has: issuerSignatures[tokenId].push(signature);
  says: the certificate's addIssuerSignature stores the officer's signature bytes without recovering it
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns empty output for an account with real code unless it vouches, and still returns
    an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32854b04, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-17 rotate-signer-before-migrating: RoundManager 0x32854b04 (proxy 0x09070327) checks
    the authority officer''s ECDSA signature only when a round is created; signContractWithEscrow in the registry
    does not recheck it, so existing rounds do not stall. The owner can name another officer in a new round; migration
    notice INFORMATIONAL liveness. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show RoundManager checks the officer's ECDSA signature only at round creation and the owner can name another officer; PQ-17 migration notice fits."
  claims: "3e45de4faa2a3edf4decfcd5853eeb6f15c3291b824f7463431f8b98bcc3e8cc"
related: []
---

## What happens

A round is created only when the authority officer named in the draft signs its terms with ECDSA. If that officer's account takes real code, round creation reverts unless it vouches; an EIP-7702 delegation keeps working. Existing rounds do not recheck the officer; the owner can name another officer.

## Evidence

- [createRound](https://etherscan.io/address/0x090703278cf61533b96be0b461941a22f74699d7#code) takes the authority officer and the escrowed signature from the round draft and checks them in _validateRound.
- [EIP712Lib.verifySignature](https://etherscan.io/address/0x090703278cf61533b96be0b461941a22f74699d7#code) recovers the signer with ECDSA and compares it with the officer named in the draft, with no ERC-1271 path.
- The linked library [0x985546c0](https://etherscan.io/address/0x985546c0e5f4d94fd4580a15fa13a991151c3525#code) carries the ecrecover call and the escrowed-signature type hash.

## Reviewer notes

### Mechanism

createRound (RoundManager.sol lines 162-168) and createRoundWithPrinters (lines 174-180), both onlyOwner through BorgAuth, call _validateRound (lines 183-230), which calls RoundManagerStorage.verifyEscrowedSignature(roundDraft.authorityOfficer, data, roundDraft.escrowedSignature) (lines 211-229) and reverts InvalidEscrowedSignature on false. The linked library (RoundManagerStorage.sol lines 632-656, at 0x985546c0...) hashes the round terms and calls EIP712Lib.verifySignature (EIP712Lib.sol lines 69-88), which does digest.recover(signature) == signer (line 87). OpenZeppelin ECDSA.recover (ECDSA.sol line 148) calls ecrecover and reverts ECDSAInvalidSignature on a zero result (lines 149-150, 172-173). The officer is named in each draft, not stored; no ERC-1271 selector is in the code. Later steps do not recover it: the registry's signContractWithEscrow (CyberAgreementRegistry.sol lines 692-750) only records the signer, voidContractFor skips its check for the finalizer (lines 763-773), and the certificate's addIssuerSignature stores the bytes (LedgerEntryToken.sol lines 237-245).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a later recheck (the row's signature-rechecked claim): verifyEscrowedSignature is called only from _validateRound in createRound and createRoundWithPrinters; the registry's signContractWithEscrow (CyberAgreementRegistry.sol lines 692-750) recovers nothing, voidContractFor skips its check for the finalizer (lines 763-773), and addIssuerSignature stores the signature bytes (LedgerEntryToken.sol lines 237-245), so existing rounds do not stall.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation or the linked library, and EIP712Lib.verifySignature only compares digest.recover(signature) with signer.
- Ruled out: a fixed gas amount (PQ-14): the library's ecrecover staticcall uses GAS (60015afa), not a constant below 6,100.
- Ruled out: a stored signer, fixed key or upgrade-only key: the expected signer is roundDraft.authorityOfficer (RoundManager.sol line 212), supplied by the owner in each draft; a new round can name another officer. PQ-17 is the closest pattern.
- Ruled out: the address not in use: the proxy is initialized (slot = 1), its EIP-1967 slot names 0x09070327..., the factory's reference implementation, and the CyberCorp's roundManager() returns it.
- Ruled out: an upgrade as the only way to change the key: _authorizeUpgrade is owner-gated and accepts only the factory's reference implementation (RoundManager.sol lines 583-589), but a new draft names another officer without one.
- Ruled out: a lock or loss: the check gates round creation, not an exit; the contract holds 0 ETH and its value is $0.
- Ruled out: other copies: the dossier lists none; this card covers this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
