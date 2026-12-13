---
id: antidrain-0000004a-7702-own-key-only
format: 2
title: Drained accounts' funds lock if they take Antidrain logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  name: Antidrain
  project: antidrain
  code: verified
  code_url: https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b42529ac1f527e457e520fb9db2db65819ab6c4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell accounts on Antidrain to keep the EIP-7702 delegation, or rescue their funds, before taking this logic
  as real code.
evidence_level: source
checks:
- id: code
  code: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  is: contract
  says: the address holds real contract code, the Antidrain logic
  for:
  - notes
- id: notice
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  lines:
  - 7
  - 9
  has: EIP-7702 rescue relay. Compromised EOAs delegate to this contract;
  says: the logic is a rescue relay for compromised accounts that delegate to it
  for:
  - what
  - whose
- id: team
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 13
  has: '@custom:website https://antidrain.dev'
  says: the verified source names its team's website, antidrain.dev
  for:
  - project
- id: fee
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 38
  has: FEE_BPS   = 2000;
  says: the fee is 2,000 basis points, 20%
  for:
  - what
- id: own
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 232
  has: if (_recover(hash, signature) == address(this)) return 0x1626ba7e;
  says: the ERC-1271 answer is yes only when the signature recovers the account itself
  for:
  - evidence-1
  - justification
  - what
- id: selfonly
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 231
  has: if (address(this) == _SELF) revert Unauthorized();
  says: isValidSignature runs only in a delegating account, never at this address
  for:
  - evidence-1
  - what
- id: ivshere
  call: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  reverts: true
  says: at this address isValidSignature reverts
  for:
  - evidence-1
- id: sigacct
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 533
  has: if (_recover(digest, signature) != account) revert InvalidSignature();
  says: rescue requires the signature to recover the account being rescued
  for:
  - what
- id: deleg
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  lines:
  - 546
  - 554
  has: valid := and(eq(first3, 0xef0100), eq(codeAddr, self))
  says: the relay accepts an account only if its code is a 23-byte EIP-7702 delegation to this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegcall
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 351
  has: _verifyDelegation(account);
  says: rescue checks the delegation before it recovers the signature
  for:
  - action
  - evidence-2
  - what
- id: execguard
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 406
  has: if (msg.sender != _SELF) revert Unauthorized();
  says: the account's sweep runs only when this relay calls it
  for:
  - action
  - evidence-2
  - what
- id: sweep
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 423
  has: _sendNativeWithFee(safeRecipient, fw);
  says: the sweep sends the account's own ETH to the safe recipient, less the fee
  for:
  - what
  - whose
- id: pause
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 475
  has: function blockAccount(address account) external onlySelf onlyOwner whenNotPaused {
  says: the owner can block an account from the relay
  for:
  - evidence-3
- id: paused
  call: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  fn: paused()(bool)
  is: 'false'
  says: the relay is not paused
  for:
  - evidence-3
- id: owner
  call: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  fn: owner()(address)
  is: '0x1b42529ac1f527e457e520fb9db2db65819ab6c4'
  says: the owner that can pause the relay and block accounts
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  is: '0'
  says: this address holds no ETH
  for:
  - evidence-3
- id: recover
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 717
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover builtin, with all remaining gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000004a-7702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Antidrain 0x0000004a (verified; project from its @custom:website line)
    answers ERC-1271 only for the account''s own key (line 232), and its relay accepts only accounts whose code
    is a 23-byte EIP-7702 delegation to it (lines 546-554); withdrawals run only from the relay (lines 378, 406).
    An account that takes this logic as real code loses the ERC-1271 check and every way out, so its funds lock:
    PQ-20, INFORMATIONAL. Not paused; the relay holds no ETH. Which accounts delegate to it and their holdings stay
    open questions, so it stays a candidate. This row was added in this lane as the relay''s second issue. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only address(this) (Antidrain.sol:232), the relay needs a 7702 delegation (546-554, 351), and execute* need msg.sender==_SELF (378, 406)"
  claims: "60cc4816503dc82074d7febe7a871066153f9dd26a0eb311ee94419772927b5a"
related: []
---

## What happens

Antidrain is EIP-7702 logic that lets a sponsor move a drained account's tokens and ETH to a safe wallet, less a 20% fee, on the account's signature. Its ERC-1271 answer accepts only the account's own key. As real code, an account would lose both and could not send transactions: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) answers ERC-1271 yes only when ECDSA recovers the account's own address; it keeps no other key.
- Its [relay](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) moves an account's funds only if the account's code is an EIP-7702 delegation to this address.
- The relay is not paused; its [owner](https://etherscan.io/address/0x1b42529ac1f527e457e520fb9db2db65819ab6c4) can pause it and block accounts. This address holds no ETH.

## Reviewer notes

### Mechanism

Antidrain (verified, not a proxy) runs two ways, told apart by the immutable _SELF. At this address, moveERC20 (lines 258-315) and rescue (330-362) first require, through _verifyDelegation (542-560, called at 277 and 351), that the account's code is exactly 0xef0100 followed by this address; then they recover the EIP-712 signature and require it to equal the account (305, 533), and call the account's executeMoveERC20 or executeRescue, which run only for msg.sender == _SELF (378, 406) and send its tokens and ETH to the safe recipient, 20% to the fee wallet. In a delegating account, isValidSignature (230-234) returns 0x1626ba7e only when ecrecover gives address(this); at this address it reverts (231). receive and fallback only accept value. Under EIP-8151 a delegation still recovers, so nothing changes for delegated accounts. An account that took this logic as real code would get nothing back from ecrecover, so every ERC-1271 request fails; the relay refuses it at the delegation check before any recovery, and EIP-3607 stops it sending, so nothing moves what it holds. The lock of the rescue path comes from the delegation check, not from EIP-8151; only the ERC-1271 answer is lost to EIP-8151 itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the logic never asks another contract; isValidSignature compares the recovered address with address(this) only (line 232), and the relay compares with the account named in the call (305, 533).
- Ruled out: direct-path: an account with real code cannot send transactions (EIP-3607); the execute functions accept only this relay (378, 406), which refuses an account that is not a 23-byte delegation to it (542-560). The owner's functions (436-487) move no account's funds.
- Ruled out: breaks-by-itself: _recover calls ecrecover with all remaining gas (line 717); no fixed gas amount, and a delegated account still recovers under EIP-8151. The only fixed gas is the 30,000-gas fee transfer (635), which is not a recovery.
- Ruled out: unused-implementation: this address is the logic itself and the relay entry point (real code, owner set, not paused); EIP-7702 accounts delegate to it and get no row of their own.
- Ruled out: old rating LOW: a loss that needs the account to take real code is a migration notice, INFORMATIONAL.

### Questions

- Which accounts hold an EIP-7702 delegation to 0x0000004a25e070e8ca902cb5d6cb7c90dfd00000 at block 26,438,999, and what do they hold? Listing them needs type-4 authorizations or logs.
- Did anyone call moveERC20 or rescue here in the 90 days to block 26,438,999? The dossier has no activity data for this row, and only logs (Rescued, emitted by the accounts) would show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
