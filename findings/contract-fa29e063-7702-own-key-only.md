---
id: contract-fa29e063-7702-own-key-only
format: 2
title: SolverAccount account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f"
  name: SolverAccount
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb92a51a609e85f8316004a6da9feab4421c01b43#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f'
  is: delegation
  target: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  says: 'the account''s code is an EIP-7702 delegation to SolverAccount'
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f'
  is: '1995027153074487'
  says: 'the account holds 0.002 ETH'
  for:
  - evidence-3
- id: name
  source: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  file: SolverAccount.sol
  line: 34
  has: 'contract SolverAccount is Account, ERC7821, IERC1271 {'
  says: 'the verified logic is SolverAccount'
  for:
  - name
  - what
- id: own
  source: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  file: SolverAccount.sol
  line: 129
  has: 'return ECDSA.recover(hash, signature) == address(this);'
  says: 'a signature counts only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  file: SolverAccount.sol
  line: 158
  has: 'return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);'
  says: 'a batch runs only for the EntryPoint or an executor the base contract allows'
  for:
  - action
  - evidence-2
  - what
- id: uop
  source: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  file: SolverAccount.sol
  line: 81
  has: 'onlyEntryPoint'
  says: 'validateUserOp answers only the EntryPoint'
  for:
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
- id: executor
  source: '0xb92a51a609e85f8316004a6da9feab4421c01b43'
  file: node_modules/@openzeppelin/contracts/account/extensions/draft-ERC7821.sol
  line: 68
  has: return caller == address(this);
  says: the base ERC-7821 executor rule lets only the account itself execute
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SolverAccount.sol:129 routes every signature check (validateUserOp :84-110, isValidSignature :141) to recover == address(this); execute only for EntryPoint or self (:158)."
  claims: "f8cfc4e8abd731f7cafed0e434a291fd54b65dea382ed47ef4561072cccd6fbb"
related: []
---

## What happens

This account runs SolverAccount, an intent solver account, through an EIP-7702 delegation, which keeps working. User operations, batches and ERC-1271 answers need a signature recovering the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xb92a51a609e85f8316004a6da9feab4421c01b43#code) accepts a signature only when ECDSA recovers the account itself.
- Its [batches](https://etherscan.io/address/0xb92a51a609e85f8316004a6da9feab4421c01b43#code) run only for the EntryPoint, after that check, or on the account's own call.
- The [account](https://etherscan.io/address/0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f) delegates to this logic, has nonce 2 and holds 0.002 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SolverAccount 0xb92a51a609e85f8316004a6da9feab4421c01b43 (verified). _rawSignatureValidation (line 129) returns ECDSA.recover(hash, signature) == address(this). validateUserOp (onlyEntryPoint, line 81) uses it for 65-byte signatures and for the solver signature of the intent path; isValidSignature (line 141) uses it too. ERC-7821 execute runs only for the EntryPoint or the account itself (line 158). The intent gateway only supplies a session key that the own key signs over. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb92a51a609e85f8316004a6da9feab4421c01b43)
- the delegate 0xb92a51a609e85f8316004a6da9feab4421c01b43 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfa29e0630ae9abe5a3dc6e3c8be8c26067ca643f: not verified
- Sourcify/Blockscout/Routescan for 0xb92a51a609e85f8316004a6da9feab4421c01b43: verified, name SolverAccount
- value at block 26,650,000: 0.00 ETH + 1 priced token = $4
- Source read (SolverAccount.sol; Etherscan names it src/apps/intentsv2/SolverAccount.sol, Sourcify src/utils/SolverAccount.sol, same text): every signature check goes through line 129; ERC-7821 executor is the EntryPoint or, in OpenZeppelin's ERC7821, address(this).
- Ruled out: another key: the contract stores none; the gateway's session key only enters the hash the own key signs.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; a source check now backs the ERC-7821 executor rule.
