---
id: tapbridge-f3dd84c3-fixed-signer
format: 2
title: "Tokens bridged through TapBridge never arrive if its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Users would lose the tokens they bridged: minting them needs the fixed key's voucher, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  name: TapBridge
  code: verified
  code_url: https://etherscan.io/address/0xf3dd84c3b47c16d2258e9fec6296885974f1a448#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 158
  whose: users
  basis: held
activity:
  txs_90d: 312
impact: funds-loss
unfixed: third-party
action: "Mint every voucher owed and move the bridge to a new contract with a new key before this key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  file: bridge-final/TapBridge.sol
  line: 55
  has: address signer = ECDSA.recover(messageHash, signature);
  says: bridgeIn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  file: bridge-final/TapBridge.sol
  line: 56
  has: if (signer != canister) revert Errors.AddressMismatch(canister, signer);
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  file: bridge-final/TapBridge.sol
  line: 28
  has: canister = canister_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf3dd84c3b47c16d2258e9fec6296885974f1a448'
  fn: canister()(address)
  is: '0xe815aa9f156ca4b03aa0bcaeae0332b92aa1ae7d'
  says: A signer fixed at deployment is 0xe815aa9f156ca4b03aa0bcaeae0332b92aa1ae7d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe815aa9f156ca4b03aa0bcaeae0332b92aa1ae7d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x21e3d411c46332bb33fd4afde67f05e8703882a7a7f4c1a1fbbd12c0b8bb9a46'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: "who-sends"
  source: "0xf3dd84c3b47c16d2258e9fec6296885974f1a448"
  file: "bridge-final/TapBridge.sol"
  line: 37
  has: "function bridgeIn("
  says: "bridgeIn is public and does not test its sender: the bridge user or a relayer sends it"
  for:
  - what
  - justification
  - notes
- id: "mints"
  source: "0xf3dd84c3b47c16d2258e9fec6296885974f1a448"
  file: "bridge-final/TapBridge.sol"
  line: 66
  has: "TapToken(erc20Contract).mint(account, value);"
  says: "the voucher mints the bridged tokens to the account named in it"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0xf3dd84c3b47c16d2258e9fec6296885974f1a448"
  file: "bridge-final/TapBridge.sol"
  line: 70
  has: "(bool success, ) = admin.call{value: getFee()}(\"\");"
  says: "a call forwards only the fee to the admin; the ETH held is what users sent beyond it, and no function returns it"
  for:
  - whose
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf3dd84c3b47c16d2258e9fec6296885974f1a448']
  is: 87500000000000000
  says: "the contract holds 0.0875 ETH"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2bfcb-33d5-7071-bccc-293bab2bfbad, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source and checks settle constructor-only canister, ECDSA-only bridgeIn mint, empty signer code, no setter/upgrade and 0.0875 ETH with no payout path."
  claims: "88512576eb7dca39e9df553e5cd5294a58c109fc5354818963bed9de941fda1e"
related: []
---

## What happens

TapBridge mints the tokens a user bridged in only on a voucher signed by one canister key fixed at deployment. If that key's account takes real code, no voucher is accepted and nothing replaces the key, so tokens already sent never arrive. An EIP-7702 delegation keeps working.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xf3dd84c3b47c16d2258e9fec6296885974f1a448#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xf3dd84c3b47c16d2258e9fec6296885974f1a448#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xe815…ae7d](https://etherscan.io/address/0xe815aa9f156ca4b03aa0bcaeae0332b92aa1ae7d), an account without code.

## Reviewer notes

### Mechanism

bridgeIn (bridge-final/TapBridge.sol, line 37) recovers a signer on line 55 and tests it on line 56 against a signer fixed at deployment (canister() returns 0xe815aa9f156ca4b03aa0bcaeae0332b92aa1ae7d). Neither isValidSignature selector is in the code, so that account is never asked. canister is written on line 28 of bridge-final/TapBridge.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: bridge users send the key's signature and lose the tokens for what they bridged in when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The ETH held is what users overpaid; no function pays it out whatever the signer does. No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: bridgeIn has no pause, end or cap; 312 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: INFORMATIONAL to CRITICAL: users send their tokens before the voucher, and nothing replaces the key (the census's rule on #6055, #6070).
- 2026-12-29: the ETH it holds is now a check (#6034).
