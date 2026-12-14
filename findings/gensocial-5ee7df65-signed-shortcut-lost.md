---
id: gensocial-5ee7df65-signed-shortcut-lost
format: 2
title: GEN permit and delegateBySig stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses the signed path; approve and delegate stay open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  name: Gensocial
  code: verified
  code_url: https://etherscan.io/address/0x5ee7df656a86431a818c5223488c31ac8a919ac8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9edfc2e4cd5bdbd777528753ea1c074db827a5d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell GEN holders whose accounts will take real code to call approve and delegate directly; permit and delegateBySig
  stop for them.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - action
  - evidence-3
  - what
- id: delegatesig-fn
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - action
  - evidence-3
  - what
- id: approve-fn
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve(address,uint256)
  for:
  - what
- id: delegate-fn
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: delegate(address)
  says: the deployed code has the direct delegate(address)
  for:
  - what
- id: no-1271-32
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the deployed code
  for:
  - notes
- id: no-1271-bytes
  selector: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the deployed code
  for:
  - notes
- id: permit-recover
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  line: 4866
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  lines:
  - 4867
  - 4869
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  line: 4871
  has: _approve(owner, spender, value);
  says: permit then approves the spender for the owner
  for:
  - evidence-1
- id: delegatesig-recover
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  lines:
  - 6105
  - 6110
  has: address signer = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce,
    expiry))),
  says: delegateBySig recovers the signer with ECDSA from the EIP-712 delegation digest
  for:
  - evidence-2
  - what
- id: delegatesig-nonce
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  line: 6111
  has: _useCheckedNonce(signer, nonce);
  says: the nonce checked is the recovered signer's
  for:
  - evidence-2
- id: delegatesig-delegate
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  line: 6112
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  lines:
  - 529
  - 531
  has: address owner = _msgSender();
  says: the direct approve approves for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  lines:
  - 6086
  - 6088
  has: address account = _msgSender();
  says: the direct delegate delegates the caller's votes, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  file: Gensocial.sol
  line: 1041
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover asks the ecrecover precompile for the signer
  for:
  - justification
  - what
- id: name
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: name()(string)
  is: Gensocial
  says: the token's name is Gensocial
  for:
  - notes
- id: symbol
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: symbol()(string)
  is: GEN
  says: the token's symbol is GEN
  for:
  - notes
- id: supply
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: totalSupply()(uint256)
  is: '9000000000000000000000000000'
  says: 9,000,000,000 GEN are in supply at the block
  for:
  - evidence-3
- id: approve-probe
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
  says: a plain address approves directly at the block and gets true
  for:
  - what
- id: permit-probe
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b20110effd427c3757fe037ca779b2061c8903d83647f6888ec23badeebd9d6fa3dde245fd43b9a397619d3a43fbbc26d53ae3c103be459545869145f2a4894f1'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a permit signed by 0x70997970 for spender 0x11111111 is accepted at the block from a third-party sender
  for:
  - what
- id: permit-wrong-owner
  call: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b20110effd427c3757fe037ca779b2061c8903d83647f6888ec23badeebd9d6fa3dde245fd43b9a397619d3a43fbbc26d53ae3c103be459545869145f2a4894f1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x4b800e46'
  says: the same signature under another owner reverts ERC2612InvalidSigner
  for:
  - notes
- id: impl-slot
  storage: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: deployed
  code: '0x5ee7df656a86431a818c5223488c31ac8a919ac8'
  is: contract
  bytes: 14898
  says: the address runs its own 14,898 bytes of code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ee7df65, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gensocial is an OpenZeppelin ERC20Votes token (verified source, 14,898 bytes, not a proxy) whose
    two signed shortcuts, permit and delegateBySig, recover the signer with ECDSA and never ask the account itself,
    while approve and delegate do the same acts for the caller. An owner or delegator whose account takes real code
    loses the signed paths; an EIP-7702 delegation keeps them, and the direct calls stay open. A migration notice,
    INFORMATIONAL under PQ-19; the fix is to tell holders to approve or delegate directly before moving. The author''s
    23 checks re-ran ok; the refuter agreed and added its own probes (a fresh permit and a fresh delegateBySig signature
    accepted at the block, the same permit under another owner refused). No correction was needed; the card''s Reviewer
    notes cite approve as lines 529-532 where the function closes at 533, a line range only.'
- who: "reader-89"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (4866-4871) and delegateBySig (6105-6112) recover with ecrecover and no ERC-1271 path; approve (529-533) and delegate (6086-6089) act for msg.sender, so only migration stops them."
  claims: "5a97e3ac1a4df615afe6d3d35d9a44f7e603e48be8d6b9f6953568daddf07ba5"
related: []
---

## What happens

Gensocial's GEN token lets an account approve a spender, or delegate its votes, by an ECDSA signature that anyone can submit. An account that takes real code loses this signed path; an EIP-7702 delegation keeps it, and approve and delegate still work.

## Evidence

- [permit](https://etherscan.io/address/0x5ee7df656a86431a818c5223488c31ac8a919ac8#code) approves only when the ECDSA-recovered address is the owner; approve does the same for the caller.
- [delegateBySig](https://etherscan.io/address/0x5ee7df656a86431a818c5223488c31ac8a919ac8#code) delegates the votes of the recovered signer; delegate does the same for the caller with no signature.
- [GEN](https://etherscan.io/address/0x5ee7df656a86431a818c5223488c31ac8a919ac8#code) has 9,000,000,000 tokens in supply, and both signed functions are in its deployed code.

## Reviewer notes

### Mechanism

Gensocial is an OpenZeppelin ERC20Votes token. ERC20Permit.permit (lines 4849-4872) builds the EIP-712 digest of (owner, spender, value, nonce, deadline) with the owner's nonce, recovers the signer with ECDSA.recover (line 4866) and reverts ERC2612InvalidSigner unless the recovered address equals owner (lines 4867-4869), then calls _approve(owner, spender, value) (line 4871). Votes.delegateBySig (lines 6094-6113) recovers the signer the same way (lines 6105-6110), consumes the recovered signer's nonce (line 6111) and delegates that signer's votes (line 6112). ECDSA.recover calls the ecrecover precompile (line 1041). Under EIP-8151 the precompile returns nothing when the recovered account has real code, so permit and delegateBySig stop working for an owner or delegator whose account takes real code, while an EIP-7702 delegation still recovers. The direct paths use msg.sender: ERC20.approve (lines 529-532) and Votes.delegate (lines 6086-6089). Both signed functions are in the deployed code at the block, and a permit signed by a plain key is accepted in a call there while the same signature under another owner is refused. The address is not a proxy (EIP-1967 slot zero) and its code is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners or delegators with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the deployed code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses the ecrecover builtin (line 1041) and forwards all gas, so nothing here fails without an account migrating.
- Ruled out: an unused implementation or a proxy: the EIP-1967 implementation slot is zero, the address holds its own 14,898 bytes of code, and 9,000,000,000 GEN are in supply.
- Ruled out: an owner action that closes the signed path: the only owner-gated functions are mint, transferOwnership and renounceOwnership; none of them changes permit or delegateBySig.
- Ruled out: another address running this code: the code family has one address, this one.
- Ruled out: a replay: the dossier records no replay of a real transaction for this code, so the notice rests on the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
