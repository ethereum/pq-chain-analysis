---
id: timithtestcontract-968df97e-rotate-signer-before-migrating
format: 2
title: Signature-gated mint stops if its verifier account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier account takes real code; a delegation still works and the owner
  can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  name: TimithTestContract
  code: verified
  code_url: https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace signatureVerifier with setSignatureVerifier before the signer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: mint-sig
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: contracts/TimithTestContract.sol
  lines:
  - 54
  - 64
  has: function mithWithSignature(bytes memory _signature) public callerIsUser
  says: mithWithSignature is the signed mint that hashes the caller's address and mints one token
  for:
  - evidence-1
  - what
- id: compare
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: contracts/TimithTestContract.sol
  lines:
  - 58
  - 61
  has: messageHash.recover(_signature) == signatureVerifier,
  says: the recovered address must equal the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-call
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - evidence-3
  - what
- id: ecdsa-zero
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery returns address zero as an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-revert
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the recovery is invalid
  for:
  - evidence-3
  - justification
  - what
- id: setter
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: contracts/TimithTestContract.sol
  lines:
  - 119
  - 124
  has: function setSignatureVerifier(address _signatureVerifier)
  says: setSignatureVerifier replaces the stored verifier and is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier-unset
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: signatureVerifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored signature verifier is unset at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: owner()(address)
  is: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  says: the owner that can call setSignatureVerifier at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-refused
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: setSignatureVerifier(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to setSignatureVerifier reverts
  for:
  - action
  - justification
  - what
- id: mint-reverts
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: mithWithSignature(bytes)
  args:
  - '0x21b84fb4666470cdb3ea0d67c316566f250278b77716419a45f04e062510e1964869b8259cdd7bad304977aa6140ef128d3be1dac2008aefb65fb92bb32014641b'
  from: '0xee73182c4807e0512fdd7664af6e92cefb798965'
  reverts_with: Unrecognizable Hash
  says: a valid signature over the caller's address reverts while the verifier is unset
  for:
  - what
- id: mint-with-verifier
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  data: '0xf805199e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004121b84fb4666470cdb3ea0d67c316566f250278b77716419a45f04e062510e1964869b8259cdd7bad304977aa6140ef128d3be1dac2008aefb65fb92bb32014641b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xee73182c4807e0512fdd7664af6e92cefb798965'
  override:
    '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000ee73182c4807e0512fdd7664af6e92cefb798965'
  is: 0x
  says: with slot 10 set to that signer, the same signed mint succeeds
  for:
  - what
- id: no-1271
  bytecode: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  has: 9080840390855afa
  says: the recovery call forwards all remaining gas, not a fixed amount
  for:
  - notes
- id: mint-selector
  selector: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: mithWithSignature(bytes)
  says: the runtime code dispatches mithWithSignature
  for:
  - notes
- id: code-here
  code: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  is: contract
  bytes: 8793
  says: this address runs the deployed contract code itself
  for:
  - notes
- id: supply
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: totalSupply()(uint256)
  is: 58
  says: 58 tokens exist at the block
  for:
  - notes
- id: minting
  call: '0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d'
  fn: isMintingPublic()(bool)
  is: true
  says: the separate paid public mint is open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-968df97e-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TimithTestContract 0x968df97e: mithWithSignature (TimithTestContract.sol 54-64) hashes abi.encodePacked(msg.sender)
    with keccak256, wraps toEthSignedMessageHash, recovers through ECDSA.recover (ECDSA.sol 102-105, tryRecover
    173-176: ecrecover then InvalidSignature on address(0); reverts ''ECDSA: invalid signature''), requires the
    recovered address to equal signatureVerifier (59) and mints one token; callerIsUser requires tx.origin == msg.sender
    (45). setSignatureVerifier (119-124) is the only writer and is onlyOwner (Ownable.sol 43); owner() is 0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9
    (no code, nonce 342), non-owner calls revert. signatureVerifier is unset at the block (signed mint reverts today;
    the owner can set one). No ERC-1271 selector; ecrecover forwards all gas; no fixed gas amount. PQ-17 INFORMATIONAL
    migration notice: a verifier set here rotates via setSignatureVerifier before its account takes real code. Refuter
    agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: mithWithSignature (TimithTestContract.sol 54-64) recovers with ECDSA.recover (tryRecover: ecrecover, InvalidSignature on address(0), reverts 'ECDSA: invalid signature') and requires the recovery to equal the stored signatureVerifier (59), minting one token; setSignatureVerifier (119-124) is onlyOwner behind owner 0xb3fd6c6c... (no code, nonce 342) and a non-owner call reverts; signatureVerifier is unset at the block; no ERC-1271 selector; ecrecover forwards all gas. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "cc0a852a198041aa7bbb456ef8cbf774e08bd98699edb03e7657dab320e33922"
related: []
---

## What happens

This NFT contract mints one token to a caller whose ECDSA signature over their address recovers to the stored signatureVerifier. The verifier is unset at the block; the owner can set one with setSignatureVerifier, and if that account takes real code signed mints revert until the owner replaces it.

## Evidence

- [The mint](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) recovers an ECDSA signature over the caller's address and requires it to equal the stored signatureVerifier.
- [The setter](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) is onlyOwner; the verifier is unset at the block and the owner holds no code and has sent transactions.
- [ECDSA recovery](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) reverts when ecrecover returns no address, so a verifier account with real code fails every signed mint.

## Reviewer notes

### Mechanism

mithWithSignature (TimithTestContract.sol lines 54-64) hashes abi.encodePacked(msg.sender) with keccak256, wraps it with toEthSignedMessageHash, recovers through ECDSA.recover (ECDSA.sol lines 102-105, tryRecover lines 173-176: ecrecover, then InvalidSignature when the result is address(0); _throwError reverts "ECDSA: invalid signature", lines 26-27), requires the recovered address to equal the storage signatureVerifier (line 59), and mints one token to msg.sender. callerIsUser requires tx.origin == msg.sender (line 45). setSignatureVerifier (lines 119-124) is the only writer of signatureVerifier and is onlyOwner (Ownable.sol line 43). At block 26,438,999 signatureVerifier() is 0x0 and owner() is 0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9, an account with no code and nonce 342; a non-owner call to setSignatureVerifier reverts Ownable: caller is not the owner. A valid signature over a caller's own address reverts Unrecognizable Hash while the slot is zero; with slot 10 set to that signer by stateDiff override the same call succeeds, so slot 10 is signatureVerifier and the path opens once the owner sets one. Under EIP-8151 ecrecover returns nothing once the recovered account has real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts and every signed mint fails until the owner replaces the key. The runtime code has no ERC-1271 selector and the recovery forwards GAS (bytecode 9080840390855afa), not a fixed amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the runtime code contains neither 0x1626ba7e nor 0x20c13b0b, and mithWithSignature compares the ECDSA recovery directly with signatureVerifier.
- Ruled out: No fixed gas on the recovery: the ecrecover staticcall forwards GAS (bytecode 9080840390855afa), so the higher price under the change does not break it by itself.
- Ruled out: No signature re-checked later: the signature is checked and used in the same mithWithSignature call; nothing stores it for a later step.
- Ruled out: Not an unused implementation: this address runs the contract's own code (8,793 bytes, no delegatecall, no proxy), and the dossier lists no copies.
- Ruled out: Not a direct-call twin of the signed act: the free signed mint needs the signature; mint(amount) is a separate paid public mint and ownerMint is onlyOwner.
- Ruled out: Dormant but not closed: signatureVerifier is unset at the block, yet the owner is a live EOA (no code, nonce 342) that can call setSignatureVerifier, so the path can be opened again.
- Ruled out: The tx.origin == msg.sender gate (callerIsUser) is not filed on its own; it does not change this notice.
- Ruled out: No replay or sender-gas-limit issue: the dossier records no transactions or replays for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
