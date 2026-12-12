---
id: stablebondcoinsv02-ead96966-signed-shortcut-lost
format: 2
title: UAH eStable holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  name: StableBondCoinsV02
  code: verified
  code_url: https://etherscan.io/address/0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940#code
  proxy_of: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  fn: name()(string)
  is: UAH eStable
  says: the token answers the name UAH eStable at this address
  for:
  - what
- id: supply
  call: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  fn: totalSupply()(uint256)
  is: 10038207300003
  says: the token has a supply at this address
  for:
  - evidence-3
- id: impl-slot
  storage: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  says: the implementation slot names the code this proxy runs
  for:
  - evidence-3
- id: permit-src
  source: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  file: ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: match
  source: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940'
  file: ERC20Upgradeable.sol
  line: 149
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000000
  from: '0x1474ef8a8B20e94692330A6446a233D4CAE9a296'
  is: true
  says: a direct approve from an account executes at this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1474ef8a8B20e94692330A6446a233D4CAE9a296'
  - '0x1111111111111111111111111111111111111111'
  - 1000000
  - 1794970479
  - 28
  - '0x9f222354125f4657cba8ec1f629a5dea0a2d05db244fb428657aee91acf67133'
  - '0x21612fecff6ac7ce7b2044e1eafd1593df631d6b7f2363fb8fe573ae56b4fc7d'
  is: 0x
  says: a permit signed by a code-less account executes at this address
  for:
  - action
  - evidence-3
  - what
- id: held
  call: '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xead969667b7d9cc0688814e131f0d50bcfa865bf'
  is: 13761653971
  says: the proxy holds some of the token itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ead96966, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live UAH eStable proxy (EIP-1967 implementation 0xca24d043, removed as unused at its own address),
    verified source: permit recovers with ECDSA (ECDSA.sol:148) and reverts unless the signer equals the holder
    (lines 67-69), neither ERC-1271 selector is in the implementation''s code, and the direct approve sets the same
    allowance, so only a holder whose account takes real code loses the signed path. Proxy state at block 26,438,999:
    getInitializedVersion 2, name UAH eStable, totalSupply 10,038,207.300003 at 6 decimals; a permit signed by a
    code-less account really executes (nonce 0, deadline past the block time, the EIP-712 separator matching the
    on-chain one). The proxy holds 13,761,653,971 of its own unpriced token, so the card''s /bin/bash in ETH and
    priced tokens is not a holds-nothing claim. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the signer to equal the holder, no ERC-1271 selector exists, a valid permit executes at the block, and a direct approve sets the same allowance."
  claims: "bf16774c7d47d8c9576a5e81715b5875ff7a6952c321e8909c29b88b6d2c4bd1"
related: []
---

## What happens

The UAH eStable token at this address lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940#code) sets the caller's own allowance without a signature.
- [this proxy](https://etherscan.io/address/0xead969667b7d9cc0688814e131f0d50bcfa865bf) runs that code and holds the token's state; a permit signed by a code-less account executes here.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 66), which calls ecrecover (ECDSA.sol, line 148), and reverts unless the recovered address equals the holder (lines 67-69); it then sets the allowance (line 71). approve (ERC20Upgradeable.sol, line 149) sets the caller's own allowance with no signature. Nothing asks the holder's account: neither isValidSignature selector is in the implementation's 8,684 bytes, and permit has no such branch. At block 26,438,999 the proxy 0xead969667b7d9cc0688814e131f0d50bcfa865bf names 0xca24d0434ff544f4df7a5ffa65f2c1a5c4257940 in its EIP-1967 implementation slot, is initialized at version 2, answers the name UAH eStable, and a permit signed by a code-less account executes there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code test for a holder with code: neither isValidSignature selector appears in the implementation's code, and permit's source has no branch that asks the holder's account.
- Ruled out: another signed function left out of this card: the source recovers a signature only in permit; StableBondCoins, its upgrade and the OpenZeppelin libraries hold no other recovery.
- Ruled out: a dead or uninitialized permit path: at the block the proxy is initialized at version 2, its domain separator matches name UAH eStable, version 1, chain id 1 and this address, and a permit signed by a fresh code-less account executes there.
- Ruled out: an address not in use: totalSupply at the proxy reads 10038207300003 base units with 6 decimals; the uninitialized implementation was removed as its own row, and this card rests on the proxy's live state.
- Ruled out: a fixed-gas recovery: permit calls ECDSA.recover directly and the source passes no gas amount to the precompile.
- Ruled out: an address holding nothing: balanceOf at the proxy reads 13761653971 base units of the token itself, so the card makes no claim that it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
