---
id: tethertoken-d17c1161-signed-shortcut-lost
format: 2
title: TetherToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval path, and only by moving its account to real code; direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  name: TetherToken
  code: verified
  code_url: https://etherscan.io/address/0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Whoever initializes this token should tell its holders that permit stops once an account takes real code
  and that approve still works.
evidence_level: source
checks:
- id: code
  code: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  is: contract
  bytes: 8205
  says: this address runs its own 8,205-byte token code
  for:
  - notes
- id: not-a-proxy
  storage: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: init-slot
  storage: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  slot: 0
  is: 0
  says: 'the Initializable flags in slot 0 are zero: the token was never initialized'
  for:
  - evidence-2
  - what
- id: typehash-slot
  storage: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  slot: '0x66'
  is: 0
  says: 'the permit typehash slot is zero: initialize, which sets it, never ran'
  for:
  - notes
- id: owner-unset
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner at the block
  for:
  - evidence-2
  - what
- id: name-empty
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: name()(string)
  is: ''
  says: the token's name is an empty string at the block
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the token''s total supply is zero: no account holds any'
  for:
  - evidence-2
  - what
- id: domain
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xcbcd0b24ab2231d00d078913df71c7d70444b9ca39e08cd3e31d88513b0ad744'
  says: the domain separator at the block equals the one built from the zero-name, zero-version domain an uninitialized
    deployment gives
  for:
  - notes
- id: init-open
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: TetherToken.sol
  lines:
  - 24
  - 33
  has: function initialize(
  says: initialize sets the name, owner and permit setup and has no caller check
  for:
  - what
- id: init-first
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: Initializable.sol
  line: 32
  has: 'require(_initializing || !_initialized, "Initializable: contract is already initialized");'
  says: the one-time guard allows the first initialization while the flag is false
  for:
  - notes
- id: init-call
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  data: '0x1624f6c6000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000954657374204e616d65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000d5e1f'
  is: 0x
  says: 'an eth_call of initialize with test values succeeds from an arbitrary address at the block: anyone can
    still set the token up'
  for:
  - action
  - evidence-2
  - what
- id: permit-fn
  selector: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes the EIP-2612 permit function
  for:
  - notes
- id: permit-body
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 66
  has: function permit(
  says: permit is the EIP-2612 signed approval entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: draft-ERC20PermitUpgradeable.sol
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: draft-ERC20PermitUpgradeable.sol
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: draft-ERC20PermitUpgradeable.sol
  line: 65
  has: _approve(owner, spender, value);
  says: on a matching signature permit sets the named holder's allowance
  for:
  - notes
- id: ecrecover
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: ECDSAUpgradeable.sol
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile
  for:
  - what
- id: empty-recovery
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: ECDSAUpgradeable.sol
  line: 108
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery answer is treated as an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 isValidSignature selector is absent from the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the code
  for:
  - notes
- id: approve-fn
  selector: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: approve(address,uint256)
  says: the deployed code exposes a direct approve function
  for:
  - notes
- id: approve-body
  source: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  file: ERC20Upgradeable.sol
  lines:
  - 136
  - 139
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x00000000000000000000000000000000000d5e1f'
  is: true
  says: a direct approve call succeeds from an unrelated address at the block
  for:
  - what
- id: valid-sig
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  data: '0xd505accf00000000000000000000000000d878d90adb6b5272fab74eea9213949f86006d000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbbdcff34fd65e0bdcc855c57b6528d36bfb5b7c2e4c2aa0e160241166e216db652866d3c0e43ffa418308fe82052e8fd06ad77f511481108f2949eb1209c567b'
  from: '0x00000000000000000000000000000000000d5e1f'
  is: 0x
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds from an unrelated
    sender at the block
  for:
  - evidence-3
- id: mismatch
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbbdcff34fd65e0bdcc855c57b6528d36bfb5b7c2e4c2aa0e160241166e216db652866d3c0e43ffa418308fe82052e8fd06ad77f511481108f2949eb1209c567b'
  from: '0x00000000000000000000000000000000000d5e1f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose recovered address is not the named holder reverts with the invalid-signature reason
  for:
  - evidence-3
- id: erc1271-absent
  call: '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d17c1161, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL PQ-19 migration notice: the never-initialized OZ ERC20Permit TetherToken
    (name, owner, supply and the _PERMIT_TYPEHASH slot all zero at 26438999) lets a holder approve by EIP-2612 permit
    (executed fresh-key permit succeeds, wrong-holder reverts ERC20Permit: invalid signature) or direct approve;
    under EIP-8151 a holder whose account takes real code loses only the signed path. Not Tether USDT: verified
    source is a Tether-style token with block list and owner mint, unrelated to the real USDT address. Refuter agreed,
    29 checks; corrections: the permit that works today verifies digests over the zero typehash until someone initializes;
    the stored permit calldata was one nibble short and re-serialized with a full v word it succeeds; title and
    action phrasing tidied.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok at the block and the card's sentences match them: permit is ECDSA-only with the recovered signer required to equal the named holder, approve is signature-free, the deployment is dormant (name, owner, supply, initializer and typehash slots zero) and anyone can still initialize. The reader settles it as an INFORMATIONAL PQ-19 migration notice."
  claims: "d5861c871d707edce25f07f55426a7977255cfd47a9148689f34ebba95804bd0"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: all facts and checks re-ran clean on the node at the block, the pattern and rating match the rules, and no other card covers the same issue"
  claims: "d5861c871d707edce25f07f55426a7977255cfd47a9148689f34ebba95804bd0"
related: []
---

## What happens

A holder can set an allowance here with an ECDSA-signed permit or a direct approve call. The token was never set up: it has no name, supply or owner, and anyone can still initialize it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e#code) recovers the signer with ECDSA and requires it to equal the named holder; approve is direct.
- The [contract](https://etherscan.io/address/0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e#code) was never set up: its name, owner, supply and initializer slot are zero; anyone can still initialize.
- A [permit](https://etherscan.io/address/0xd17c11618c6d39d55ee7a74f8ce0bd2bc8b91c5e#code) signed with a fresh key succeeds at the block, a wrong holder reverts, and ERC-1271 on the contract reverts.

## Reviewer notes

### Mechanism

TetherToken is an OpenZeppelin ERC20 token with EIP-2612 permit, as upgradeable-style code at its own address. permit (draft-ERC20PermitUpgradeable.sol lines 47-66) hashes the permit struct over the stored typehash and recovers the signer with ECDSAUpgradeable.recover (line 62), which calls the ecrecover precompile (ECDSAUpgradeable.sol line 107) and treats an empty answer as an invalid signature (line 108). The recovered address must equal the owner named in the call (line 63); on a match permit sets that owner's allowance (line 65). approve (ERC20Upgradeable.sol lines 136-139) sets the caller's own allowance with no signature (line 317). Neither ERC-1271 selector is in the code. The token was never initialized: the Initializable flags in slot 0, the permit typehash in slot 102 and the owner in slot 152 are zero, name() is empty and totalSupply() is 0, so nobody holds the token. DOMAIN_SEPARATOR() at the block is the zero-name domain. initialize (TetherToken.sol lines 24-33) has no caller check and the one-time guard allows the first call while the flag is false (Initializable.sol line 32); an eth_call of initialize from an arbitrary address succeeds at the block, as does a permit signed with a fresh key and a direct approve. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder; an EIP-7702 delegation still recovers. The study's runner table lists no runner for this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), permit calls no other contract, and an eth_call of ERC-1271 on the address reverts.
- Ruled out: Another signed function: the only signature recovery in the verified source is the ECDSA call permit uses; no other function recovers one.
- Ruled out: A proxy, clone, delegate or EIP-7702 account running this code: the study's runner table lists none, the code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Ruled out: A fixed gas amount on the recovery: ECDSAUpgradeable.recover calls the ecrecover builtin and forwards all remaining gas; no gas literal is set.
- Ruled out: A signature checked after another party relied on it: permit is checked in the same call that sets the allowance; nothing holds a signature for a later on-chain recheck.
- Ruled out: A set-up token with holders: name, supply and owner are all empty at the block, so the notice is dormant until someone initializes the token; a permit signed with a fresh key and a direct approve both succeed at the block.
- Ruled out: A sender-gas-limits row beside this notice: no real transaction of this address is on record, and the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
