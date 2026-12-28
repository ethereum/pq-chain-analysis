---
id: hanswalletfactory-bcb1c171-fixed-signer
format: 2
title: "HANS wallets lock if the service key's account takes code"
status: candidate
severity: INFORMATIONAL
justification: "If the key takes code, every wallet stops; the user's two guardians can free it through Base, after seven days."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  name: "HANSWalletFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Keep the service key's account free of code; before moving it, ship a factory with a new key and have users move to it."
evidence_level: executed
checks:
- id: guard
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 240
  has: "hans.code.length != 0"
  says: "every wallet's guard refuses any transaction once the service key's account has code"
  for: [what, evidence-1, justification]
- id: guard-set
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 186
  has: "setGuard(SELF)"
  says: "the factory makes itself the guard of each wallet it opens"
  for: [what, evidence-1, notes]
- id: service-signs
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 283
  has: "serviceV != 27 && serviceV != 28"
  says: "the guard also needs a typed ECDSA signature of the service key on each transaction"
  for: [what, evidence-1, notes]
- id: activate
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 117
  has: "if (hans.code.length != 0 || hana.code.length != 0) revert InvalidSetup();"
  says: "opening a wallet stops too once that account has code"
  for: [notes]
- id: activate-signed
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 143
  has: "ECDSA.recover(digest, consent.service) != hans"
  says: "and it needs that key's ECDSA signature"
  for: [notes]
- id: fixed
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 39
  has: "address public immutable hans;"
  says: "the service key is fixed at deployment"
  for: [what, justification, action]
- id: service
  call: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  fn: "hans()(address)"
  is: "0x14fdf375df1d420ec5071b4a3573faea81a04540"
  says: "the service key at the block"
  for: [what, notes]
- id: service-policy
  call: "0x94c2e845c33a901cc169aeaf3cd4beb900b108cd"
  fn: "hans()(address)"
  is: "0x14fdf375df1d420ec5071b4a3573faea81a04540"
  says: "the wallets' policy has the same fixed key"
  for: [what, notes]
- id: service-plain
  code: "0x14fdf375df1d420ec5071b4a3573faea81a04540"
  is: "empty"
  says: "its account has no code at the block"
  for: [action, notes]
- id: runs
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f47973a7d8cc2fb29c32482d6b86730894623167/hans-wallets/README.md"
  says: "fork runs: with code there each wallet call tried is refused; a handover from Base, after seven days, frees the money"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: exit
  source: "0x94c2e845c33a901cc169aeaf3cd4beb900b108cd"
  file: "out/family/versioned-build/1/src/HANSAuthority.sol"
  line: 212
  has: "swapOwner, (r.nextFirst, hans, r.nextSecond)"
  says: "a wallet handed over on Base gets two new owners: the exit puts one of them in the service key's place"
  for: [what, evidence-2, notes]
- id: exit-guard
  source: "0x94c2e845c33a901cc169aeaf3cd4beb900b108cd"
  file: "out/family/versioned-build/1/src/HANSAuthority.sol"
  line: 213
  has: "setGuard, (address(0))"
  says: "it also removes the guard"
  for: [what, evidence-2, notes]
- id: delay
  source: "0x94c2e845c33a901cc169aeaf3cd4beb900b108cd"
  file: "out/family/versioned-build/1/src/HANSAuthority.sol"
  line: 54
  has: "RECOVERY_DELAY = 7 days"
  says: "a recovery takes seven days"
  for: [what, evidence-2, justification, notes]
- id: exit-base
  source: "0x4bd063302cb6bf32a326615175a80ca126f0bd9d"
  file: "proof/wallet-family/ExitChannel.sol"
  lines: [89, 103]
  has: "8453"
  says: "the handover has to come from Base"
  for: [what, evidence-2, justification, notes]
- id: none-open
  logs: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  topic: "0x5c72ba414c40a4376713ec45b509b710a07db890b0cad0b2b518efea496b7868"
  from: 26721640
  count: 0
  says: "the factory has logged no Created event, so it has opened no wallet by the block"
  for: [notes, whose]
- id: budget-code
  source: "0x11a4589a93f95fbd5284e54ab953cbb883d5f590"
  file: "out/family/versioned-build/1/src/HANSBudget.sol"
  line: 206
  has: "hans.code.length != 0"
  says: "paying a job from a budget stops as well"
  for: [notes]
- id: budget-close
  source: "0x11a4589a93f95fbd5284e54ab953cbb883d5f590"
  file: "out/family/versioned-build/1/src/HANSBudget.sol"
  line: 255
  has: "function closeExpired(uint256 id) external nonReentrant"
  says: "an expired budget grant can be closed by anyone, without that key"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

HANS wallets are Safes with two owners: the user's passkey and one service key, fixed at deployment. Every transaction needs both, and none passes once that key's account has code. The wallet then locks until the user's two guardians hand it to new owners through Base, which takes seven days.

## Evidence

- [Each wallet's guard](https://etherscan.io/address/0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66#code) refuses every transaction once the service key's account has code. [Runs on forks](https://github.com/ethereum/pq-chain-analysis/blob/f47973a7d8cc2fb29c32482d6b86730894623167/hans-wallets/README.md) show payments, withdrawals and removing the guard refused.
- [resumeExit](https://etherscan.io/address/0x94c2e845c33a901cc169aeaf3cd4beb900b108cd#code) replaces both owners and removes the guard, after a handover from Base. [The same runs](https://github.com/ethereum/pq-chain-analysis/blob/f47973a7d8cc2fb29c32482d6b86730894623167/hans-wallets/README.md) free all the money that way.

## Reviewer notes

### Mechanism

The factory opens each wallet as a Safe with its owners and threshold of two, installs the policy as its only module and itself as the guard. checkTransaction (HANSWalletFactory.sol, line 240) reverts when hans has any code, a delegation included, and _owners wants a typed ECDSA signature of hans. So a wallet whose service key migrated can pay nothing, can't remove the guard and can't replace the key. The key is an immutable of the factory, the policy and the budget; no function changes it. The user can't make it vouch: unfixed third-party.

The way out is resumeExit. It needs no signature of hans, but a handover recorded by the exit channel, which comes from Base. There the two guardians ask for a recovery and finish it seven days later, also when hans has code on Base. Then the two new owners sign on Ethereum.

INFORMATIONAL: no update path exists and the wallets stop, but nothing locks for good, because the guardians' recovery still moves the money. For a user whose guardians can't both sign, it would.

### Checks

- Fork runs on Ethereum at block 26,726,400 and Base at block 76,277,000. The passkey is stubbed to approve always; the messages from Base are sent as the bridge's messenger, so the real bridge isn't run.
- With code at hans: pay, withdrawEther, useFeature, setGuard and a plain transfer revert ForbiddenTransaction; the passkey alone is refused on the policy and as a module.
- resumeExit reverts before the handover and passes after it.
- Opening a new wallet stops too: activate refuses a hans with code and recovers its signature.
- payJob of the budget needs hans; closeExpired returns an expired grant without it.
- The factory has logged no Created event by the block: it has opened no wallet yet.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() and admin() give no answer.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973.
- 2026-12-28: corrected. A reader on #6013 found that the guard locks the wallets already open, not only new ones; fork runs show it, and that the recovery through Base still frees them, so the rating stays.
