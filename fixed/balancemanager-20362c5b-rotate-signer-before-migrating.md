---
id: balancemanager-20362c5b-rotate-signer-before-migrating
format: 2
title: NFTL withdrawals stop if the maintainer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the maintainer account moves to real code; the owner can then set a new maintainer
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20362c5b7ea1bedc84d28deecd47d6807bebb18a'
  name: BalanceManager
  code: verified
  code_url: https://etherscan.io/address/0xfb410365e9477704ce5ee79b2190d8a1afad9c92#code
  proxy_of: '0xfb410365e9477704ce5ee79b2190d8a1afad9c92'
  copies: 2
  family: 6908a8dfb3abb47795b641bfc1062329
  upgradeable: 'yes'
  admin: '0xbfad8949b227862f0a094c225d553c5115de6b16'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new maintainer with updateMaintainer before moving the maintainer account to real code.
evidence_level: source
checks:
- id: deposit
  source: '0xfb410365e9477704ce5ee79b2190d8a1afad9c92'
  file: contracts/BalanceManager.sol
  lines:
  - 47
  - 49
  has: safeTransferFrom(msg.sender, address(this), _amount);
  says: deposit pulls NFTL from the caller into the contract
  for:
  - what
- id: ecdsa
  source: '0xfb410365e9477704ce5ee79b2190d8a1afad9c92'
  file: contracts/BalanceManager.sol
  line: 80
  has: require(data.toEthSignedMessageHash().recover(_signature) == maintainer, "wrong signer");
  says: withdraw requires the ECDSA-recovered signer to be the stored maintainer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xfb410365e9477704ce5ee79b2190d8a1afad9c92'
  file: contracts/BalanceManager.sol
  lines:
  - 96
  - 99
  has: maintainer = _maintainer;
  says: updateMaintainer, onlyOwner, replaces the maintainer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maint
  call: '0x20362c5b7ea1bedc84d28deecd47d6807bebb18a'
  fn: maintainer()(address)
  is: '0x87e1237074760F57b424121edcA06F082700dBC2'
  says: the maintainer at the block
  for:
  - what
- id: owner
  call: '0x20362c5b7ea1bedc84d28deecd47d6807bebb18a'
  fn: owner()(address)
  is: '0x87e1237074760F57b424121edcA06F082700dBC2'
  says: the owner is the same account as the maintainer
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0x87e1237074760f57b424121edca06f082700dbc2'
  is: empty
  says: the maintainer account has no code at the block
  for:
  - what
- id: nftl
  call: '0x20362c5b7ea1bedc84d28deecd47d6807bebb18a'
  fn: nftl()(address)
  is: '0x3c8D2FCE49906e11e71cB16Fa0fFeB2B16C29638'
  says: the token the contract pays out
  for:
  - what
- id: bal
  call: '0x3c8d2fce49906e11e71cb16fa0ffeb2b16c29638'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20362c5b7ea1bedc84d28deecd47d6807bebb18a'
  is: '0'
  says: the contract holds no NFTL at the block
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
- who: r-20362c5b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BalanceManager (proxy): withdraw pays NFTL only on a voucher whose ECDSA signer is the stored
    maintainer, with no ERC-1271 path; the owner (a live account without code, also the maintainer and the ProxyAdmin
    owner) replaces it with updateMaintainer. PQ-17 migration notice, re-rated LOW to INFORMATIONAL. The refuter
    agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires the recovered signer to equal maintainer (BalanceManager.sol:80) and onlyOwner updateMaintainer (96-100) replaces it; owner and maintainer are the same codeless account at the block."
  claims: "78fce7e5c035091f455cbfbc1b4a3f43f6d75b686fd03c36b589104edcbeba0c"
related: []
---

## What happens

This contract pays out deposited NFTL tokens when its stored maintainer key signs the withdrawal with ECDSA. It holds no NFTL at this block. If the maintainer account moves to real code, withdrawals fail until the owner sets a new maintainer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xfb410365e9477704ce5ee79b2190d8a1afad9c92#code) requires the recovered signer to equal the stored maintainer; updateMaintainer lets the owner replace it.

## Reviewer notes

### Mechanism

The address is a transparent proxy for BalanceManager. deposit (lines 47-52) pulls NFTL from the caller. withdraw (lines 61-89) checks the caller's nonce, the expiry and that the signature is unused, then recovers the signer of keccak(caller, amount, nonce, expireAt) as an eth-signed message and requires it to equal the stored maintainer (line 80) before transferring NFTL. The recovery is OpenZeppelin's ECDSA library, which calls the ecrecover precompile with all gas and has no ERC-1271 branch. updateMaintainer (lines 96-100) is onlyOwner and replaces the maintainer. At the block the maintainer and the owner are the same account with no code and nonce 814; the ProxyAdmin is owned by that account too. The owner check compares msg.sender, so the owner still acts after its account takes real code and can install a new maintainer key. withdrawByDAO (lines 108-112) lets the owner move NFTL out without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a maintainer with code: withdraw compares the ECDSA-recovered address only (line 80).
- Ruled out: a gas amount fixed in code: the ECDSA library calls ecrecover with all gas.
- Ruled out: other copies: the copies table lists only this address for its code family.
- Ruled out: a direct path for users without the maintainer's signature: none; the owner can send NFTL to anyone with withdrawByDAO (lines 108-109).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
