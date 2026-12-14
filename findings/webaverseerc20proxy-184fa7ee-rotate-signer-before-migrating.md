---
id: webaverseerc20proxy-184fa7ee-rotate-signer-before-migrating
format: 2
title: SILK withdrawals stop if this gateway's signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and it can name a new key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  name: WebaverseERC20Proxy
  code: verified
  code_url: https://etherscan.io/address/0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8#code
  copies: 4
  family: 13f6002d74f30a9d670d8625a96c8583
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  file: browser/WebaverseERC20Proxy.sol
  line: 43
  has: require(ecrecover(prefixedHash, v, r, s) == signer, "invalid signature");
  says: withdraw requires the ECDSA recovery to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  file: browser/WebaverseERC20Proxy.sol
  lines:
  - 56
  - 60
  has: parent.mint(address(this), balanceNeeded);
  says: withdraw mints what it lacks through the token and transfers the amount to the recipient
  for:
  - what
- id: setsigner
  source: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  file: browser/WebaverseERC20Proxy.sol
  lines:
  - 28
  - 31
  has: require(msg.sender == signer, "new signer can only be set by old signer");
  says: the current signer replaces the signer by a direct call
  for:
  - action
  - evidence-1
  - justification
- id: signer-slot
  storage: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  slot: '0x0'
  is: '0x000000000000000000000000d7523103ba15c1dfcf0f5ea1c553bc18179ac656'
  says: slot 0 holds the signer 0xd752...c656
  for:
  - action
- id: signer-eoa
  code: '0xd7523103ba15c1dfcf0f5ea1c553bc18179ac656'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: parent-slot
  storage: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  slot: '0x2'
  is: '0x000000000000000000000000ced4d776ab868331b2589ddb82fd9afbd22c2a20'
  says: slot 2 holds the token this contract manages, 0xced4...2a20
  for:
  - what
- id: deposits-slot
  storage: '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: recorded deposits are 0
  for:
  - notes
- id: silk-symbol
  call: '0xced4d776ab868331b2589ddb82fd9afbd22c2a20'
  fn: symbol()(string)
  is: SILK
  says: the managed token is SILK
  for:
  - what
- id: minter
  call: '0xced4d776ab868331b2589ddb82fd9afbd22c2a20'
  fn: isAllowedMinter(address)(bool)
  args:
  - '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  is: 'true'
  says: this contract may mint SILK
  for:
  - what
- id: supply
  call: '0xced4d776ab868331b2589ddb82fd9afbd22c2a20'
  fn: totalSupply()(uint256)
  is: '0'
  says: SILK has no supply
  for:
  - what
- id: cap
  call: '0xced4d776ab868331b2589ddb82fd9afbd22c2a20'
  fn: cap()(uint256)
  is: '2147483648000000000000000000'
  says: SILK's cap is 2,147,483,648 tokens, not reached
  for:
  - notes
- id: silk-bal
  call: '0xced4d776ab868331b2589ddb82fd9afbd22c2a20'
  fn: balanceOf(address)(uint256)
  args:
  - '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  is: '0'
  says: the contract holds no SILK
  for:
  - what
- id: eth-here
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-184fa7ee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WebaverseERC20Proxy 0x184fa7ee: withdraw requires ecrecover of a prefixed (to, amount, timestamp,
    chainId) hash to equal the stored signer (slot 0, 0xd752...c656, no code at block 26438999), then mints any
    shortfall of SILK (0xced4...2a20) and transfers it. Under EIP-8151 a zero recovery never matches the nonzero
    signer, so withdraw reverts. Only the current signer can replace the key, using setSigner (msg.sender == signer).
    Not a proxy, no ERC-1271 path. State at block 26438999: SILK totalSupply 0, cap not reached, this contract is
    an allowed minter, recorded deposits 0, holds no ETH and no SILK. The path is open to any withdrawal the signer
    signs, but nothing is held yet. Rating INFORMATIONAL, PQ-17 rotate-signer-before-migrating, whose null. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms signer-gated ECDSA withdrawals and direct signer rotation; pinned reads establish a live signer, mint permission, available cap and zero ETH/SILK; no duplicate exists."
  claims: "6c150ce000a6ca62147a53e3bc9ec54a2480341698742017ee891ef8cddaa14c"
related: []
---

## What happens

This contract pays out SILK, minting what it lacks, for withdrawals its stored signer signs with ECDSA. If the signer's account takes real code, withdrawals stop; an EIP-7702 delegation still works. SILK has no supply; the contract holds no ETH and no SILK.

## Evidence

- [withdraw](https://etherscan.io/address/0x184fa7ee0564b3f23c95c94d4f29dde4f2e0b3b8#code) requires ecrecover to return the stored signer; setSigner lets that signer name a new one.

## Reviewer notes

### Mechanism

withdraw (lines 39-61) hashes to, amount, timestamp and chainId under the Ethereum signed-message prefix, requires ecrecover to equal the stored signer (slot 0, 0xd752...c656, an account without code), marks the hash used, mints to itself through the SILK token any amount above its recorded deposits, and transfers amount to the recipient. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; zero never equals the stored nonzero signer, so withdraw reverts with invalid signature. setSigner (lines 28-31) and setERC20Parent check msg.sender == signer, so the signer rotates by a direct call from its own account. At the block SILK (0xced4...2a20) has a total supply of 0, its cap is not reached, this contract is an allowed minter and its recorded deposits are 0; the path is open to any withdrawal the signer signs.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: withdraw has none (lines 39-61).
- Ruled out: a rated issue: ecrecover is called with all gas, and nothing fails with nobody migrating.
- Ruled out: a closed path: the signer is an account without code and this contract is still an allowed SILK minter, so a signed withdrawal can run.
- Ruled out: an unset key: slot 0 holds a nonzero signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
