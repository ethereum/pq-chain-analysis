---
id: erc20faucetd-0eb9ec8c-signed-shortcut-lost
format: 2
title: LBTC faucet token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  name: ERC20FaucetD
  code: verified
  code_url: https://etherscan.io/address/0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff#code
  copies: 4
  family: e0ba2ffcea1f4eb0b2b5776ad83db92d
  upgradeable: 'no'
  admin: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: permit-body
  source: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 49
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit hashes the EIP-712 permit with the holder's nonce and recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder argument, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover builtin directly, with no gas cap
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: sel-permit
  selector: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: sel-approve
  selector: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: approve(address,uint256)
  says: the runtime code has the approve function
  for:
  - notes
- id: name
  call: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: name()(string)
  is: LBTC
  says: the token's name at the block is LBTC
  for:
  - what
- id: symbol
  call: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: symbol()(string)
  is: LBTC
  says: the token's symbol at the block is LBTC
  for:
  - notes
- id: decimals
  call: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: decimals()(uint8)
  is: 8
  says: the token has 8 decimals
  for:
  - notes
- id: supply
  call: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's total supply at the block is zero
  for:
  - evidence-3
  - what
- id: tap
  source: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  file: test/TestContracts/ERC20FaucetD.sol
  lines:
  - 39
  - 48
  has: function tapTo(address receiver) public {
  says: tap and tapTo are public and mint tapAmount to a receiver once per period
  for:
  - evidence-3
  - what
- id: owner
  call: '0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff'
  fn: owner()(address)
  is: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  says: the contract's owner is 0xeba5864d192954d02fb0da889bd1bd60493d83f6
  for:
  - notes
- id: owner-code
  code: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  is: empty
  says: the owner account has no code at the block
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
- who: r-0eb9ec8c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: LBTC (ERC20FaucetD) permit uses ECDSA.recover against holder with
    no ERC-1271, direct approve stays open; totalSupply 0 at block but public tap/tapTo can mint; standalone token,
    owner code-less'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; LBTC permit uses ECDSA.recover against holder with no ERC-1271 selector, approve is direct; supply 0 at block with public tap minting."
  claims: "9714a4472b44a88ee56472d176380458ab1868b03655406d1c662051b4bf6b61"
related: []
---

## What happens

LBTC is an ERC-20 faucet token with a signed permit and a direct approve. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. At the block the token has no supply; anyone can call tap to mint.

## Evidence

- [permit](https://etherscan.io/address/0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x0eb9ec8c46a1424c0a2ee429b8b42ffec20d4eff#readContract) has no supply at the block; anyone can call tap to mint.

## Reviewer notes

### Mechanism

ERC20FaucetD inherits OpenZeppelin 4.9.4 ERC20Permit and Ownable. permit (ERC20Permit.sol lines 49-68) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 64), requires the signer to equal the holder argument (line 65), and calls _approve(owner, spender, value) (line 67). ECDSA.recover calls the ecrecover builtin directly with no gas cap (ECDSA.sol line 139). There is no ERC-1271 branch. approve (ERC20.sol lines 136-140) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 the token's name and symbol are LBTC, decimals 8, totalSupply 0, owner 0xeba5864d192954d02fb0da889bd1bd60493d83f6 (an account with no code), tapAmount 1e20, tapPeriod 86400. tap and tapTo (ERC20FaucetD.sol lines 39-48) are public and mint tapAmount to any receiver once per tapPeriod, so the token can gain holders without the owner. allowance() is overridden to return max for wildcard spenders (lines 57-59), which adds no signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 49-68) and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls the ecrecover builtin directly with no gas cap (ECDSA.sol line 139), so nothing fails on activation day with nobody migrating.
- Ruled out: a signature checked again after another party relied on it: permit is checked in the same call that sets the allowance.
- Ruled out: a lost right: approve (ERC20.sol lines 136-140) sets the same allowance for the caller with no signature; an EIP-7702 delegation keeps working.
- Ruled out: an implementation used only behind proxies: not a proxy and no upgrade function; the token has its own name, owner and supply at this address.
- Ruled out: a dormant contract: anyone can call tap to mint to a receiver (ERC20FaucetD.sol lines 39-48); the supply is zero at the block only because nobody has tapped yet.
- Ruled out: a second signed path: the verified source has one ECDSA recovery, ERC20Permit.sol line 64; mint and mock_setWildcardSpender are owner-only, and the owner is not renounced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
