---
id: frxsocialaccount-64113769-7702-own-key-only
format: 2
title: FrxSocialAccount account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x641137692de3644f034eba18794df5af682c2d3e'
  name: FrxSocialAccount
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x057c92bd351f01573d6ca9dfe23035f1b7aa9147#code
  proxy_of: null
  copies: 64
  family: '0xcbd11d568b525710403257353cf584c63954c6e093a62b8b8b7640eebe8641d6'
  upgradeable: null
  admin: null
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x641137692de3644f034eba18794df5af682c2d3e'
  is: delegation
  target: '0x057c92bd351f01573d6ca9dfe23035f1b7aa9147'
  says: the account's code is an EIP-7702 delegation to 0x057c92bd
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x641137692de3644f034eba18794df5af682c2d3e'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x641137692de3644f034eba18794df5af682c2d3e'
  is: '10117548942432765'
  says: the account holds 0.0101 ETH
  for:
  - evidence-3
- id: name
  source: '0x057c92bd351f01573d6ca9dfe23035f1b7aa9147'
  file: FrxAccount.sol
  has: contract FrxSocialAccount is EIP712, NoncesUpgradeable, SignerEIP7702 {
  says: the verified logic is FrxSocialAccount
  for:
  - name
  - what
  line: 50
- id: own
  source: '0x057c92bd351f01573d6ca9dfe23035f1b7aa9147'
  file: FrxAccount.sol
  has: if (!_rawSignatureValidation(_hashTypedDataV4(structHash), signature)) revert InvalidSignature();
  says: a signed call needs a signature by the account's own key
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 184
- id: erc1271
  source: '0x057c92bd351f01573d6ca9dfe23035f1b7aa9147'
  file: FrxAccount.sol
  has: 'return _rawSignatureValidation(_hash, _signature) ? EIP1271_MAGIC_VALUE : EIP1271_INVALID;'
  says: its ERC-1271 answer uses the same check
  for:
  - evidence-1
  - what
  line: 161
- id: rescue
  source: '0x057c92bd351f01573d6ca9dfe23035f1b7aa9147'
  file: FrxAccount.sol
  has: if (_getRecoveryHash() != keccak256(abi.encode(preImage))) revert IncorrectRecoveryPhrase();
  says: a fixed guardian with the recovery phrase can make any call
  for:
  - evidence-2
  - what
  line: 216
- id: rhash
  storage: '0x641137692de3644f034eba18794df5af682c2d3e'
  slot: '0x8071cf588e50151b6673d32581ec7d4c7d5432d29e40fb53caa1283eee020c66'
  is: '0xe7c4c253c14ae33c28ad6ed50e3aa7fa41aa48a71aa6657b0e699149cad78514'
  says: the account has stored a recovery hash, so rescue can run
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26590000: delegation, own-key ERC-1271 acceptance and refusal, nonce and balance. INFORMATIONAL migration notice, no open questions."
  claims: "7e5d3a76b1d037184909ce176aea575c6dd028486e9ddedf920a79f3842d0dea"
related: []
---

## What happens

This account runs FrxSocialAccount through an EIP-7702 delegation, which keeps working. Its signed calls and ERC-1271 answers count only for its own key; a guardian with its recovery phrase can act. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x057c92bd351f01573d6ca9dfe23035f1b7aa9147#code) runs signed calls only when the signature recovers the account's own address.
- Its [rescue](https://etherscan.io/address/0x057c92bd351f01573d6ca9dfe23035f1b7aa9147#code) lets a fixed guardian with the account's recovery phrase make any call.
- The [account](https://etherscan.io/address/0x641137692de3644f034eba18794df5af682c2d3e) delegates to this logic, has nonce 1 and holds 0.0101 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to FrxSocialAccount 0x057c92bd351f01573d6ca9dfe23035f1b7aa9147 (verified). execute (lines 178-187) and isValidSignature (line 161) use SignerERC7702's check, which accepts only a signature recovering to address(this). rescue (lines 214-219) lets the fixed RECOVERY_GUARDIAN make any call when it presents the preimage of the recovery hash this account stored; so as real code only its own signatures stop. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 11 new accounts delegating to 0x057c92bd351f01573d6ca9dfe23035f1b7aa9147; type-4 authorizations since 2026-10-20 show 25 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: funds-locked: the account stored a recovery hash (storage check), so the guardian's rescue path can move what it holds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 18 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 11 -> 64, every account on the delegate at block 26,590,000 (#3670).
