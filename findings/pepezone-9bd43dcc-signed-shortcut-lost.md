---
id: pepezone-9bd43dcc-signed-shortcut-lost
format: 2
title: PepeZone holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  name: PepeZone
  code: verified
  code_url: https://etherscan.io/address/0x9bd43dcc42ff2187ffe2101d483a08173582b82f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb34ff44cd68e0af7f04b60cd47c7ae93c730ef8e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/common/EIP712MetaTransaction.sol
  line: 49
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/common/EIP712MetaTransaction.sol
  line: 73
  has: address signer = ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: verify recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/common/EIP712MetaTransaction.sol
  line: 75
  has: return signer == user;
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/common/EIP712MetaTransaction.sol
  line: 52
  has: (bool success, bytes memory returnData) = address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: after verifying it calls itself with the function signature and the user's address appended
  for:
  - what
- id: msgsender
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/common/EIP712MetaTransaction.sol
  lines:
  - 78
  - 90
  has: sender = msg.sender;
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: base-msgsender
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: contracts/zone/Base.sol
  lines:
  - 85
  - 93
  has: return EIP712MetaTransaction.msgSender();
  says: the contract's _msgSender resolves the caller through msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 112
  - 122
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the caller act as owner or approved operator without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: total-supply
  call: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: totalSupply()(uint256)
  is: 166
  says: 166 tokens are minted at this address, so the collection is in use
  for:
  - evidence-3
  - what
- id: name
  call: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: name()(string)
  is: .pepe
  says: the contract's on-chain name is .pepe
  for:
  - what
- id: symbol
  call: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: symbol()(string)
  is: PEPE
  says: the collection's symbol is PEPE
  for:
  - what
- id: no-proxy
  storage: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: exec-revert
  call: '0x9bd43dcc42ff2187ffe2101d483a08173582b82f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: Signer and signature do not match
  says: executeMetaTransaction is reachable at this address and rejects a bad signature
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9bd43dcc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PepeZone is an ERC-721 collection with 166 tokens minted at the block, not a proxy and no other
    card on its code. A holder acts by an EIP-712 relayed call through executeMetaTransaction, which recovers the
    signer with ecrecover and requires it to equal the named user, with no ERC-1271 path; a holder whose account
    takes real code loses the relayed call, while direct approve, transferFrom and register act for msg.sender through
    msgSender. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: call
    the token directly once the account takes real code. Corrections to the author''s draft: none; the refuter agreed
    without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction compares ecrecover directly with the named user and no ERC-1271 selector is in the code, direct approve/transferFrom act for msg.sender, and 166 tokens exist at the non-proxy address."
  claims: "ae1eb9fbb184121d2d5bb705d7ecb67f6714176ce712e5e182a5f79072b21e4f"
related: []
---

## What happens

PepeZone is an NFT collection with 166 tokens minted at this address. A holder can act through a signed meta-transaction that a relayer submits, or call the contract directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9bd43dcc42ff2187ffe2101d483a08173582b82f#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve](https://etherscan.io/address/0x9bd43dcc42ff2187ffe2101d483a08173582b82f#code) acts for the direct caller; the contract reads an appended address only when it calls itself.
- The [collection](https://etherscan.io/address/0x9bd43dcc42ff2187ffe2101d483a08173582b82f#code) has 166 tokens minted at this address.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/common/EIP712MetaTransaction.sol, lines 35-57) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature, and requires verify(userAddress, metaTx, sigR, sigS, sigV) (line 49). verify (lines 72-76) recovers the signer with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS) (line 73), requires it to be non-zero, and returns signer == user (line 75). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (line 52). BaseZone._msgSender (contracts/zone/Base.sol, lines 85-93) returns EIP712MetaTransaction.msgSender(), which (lines 78-90) reads the appended address only when msg.sender == address(this) and returns msg.sender otherwise, so direct calls to approve, transferFrom, register and the other functions act for the caller. The contract never calls the signer's account and has no ERC-1271 path; under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with "Signer and signature do not match", while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: the only signature check is verify (lines 72-76), which compares the ecrecover result directly; neither isValidSignature selector is in the bytecode.
- Ruled out: another signed function: the verified source has ecrecover only in EIP712MetaTransaction.sol (line 73); there is no permit or delegateBySig.
- Ruled out: a fixed gas amount on the recovery: line 73 calls ecrecover directly, with no assembly call and no gas cap, and the dossier lists no replay.
- Ruled out: a signature checked after another party relied on it: verify runs on line 49 and the relayed call is made in the same transaction on line 52; nothing stores a signature for a later step.
- Ruled out: a locked exit: direct calls to approve (ERC721.sol, lines 112-122), transferFrom (lines 150-159), register (Base.sol, lines 48-63) and the other functions act for msg.sender through _msgSender, so the same acts stay open by a direct call.
- Ruled out: an unused implementation or retired copy: the address is not a proxy (EIP-1967 slot empty) and totalSupply() is 166 at the block, so 166 tokens are minted at this address; the dossier lists no other copy of this code.
- Ruled out: a replay or a transaction: the dossier lists none, and the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
