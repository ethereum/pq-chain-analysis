---
id: contract-89d88bad-7702-own-key-only
format: 2
title: Account accepts only its own key; real code would lock its funds
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its delegation; as real code this logic would lock what the account
  holds.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc'
  code: bytecode
  code_url: https://etherscan.io/address/0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc#code
  copies: 6
  family: '0x989ec417b73fdc2dab921034a4aad6f9058f38cbecc877dea468527fbb40d468'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out, before giving this account real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc'
  is: delegation
  bytes: 23
  target: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  says: the account holds an EIP-7702 delegation to the logic at 0x5d5f2787
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ecrec
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: relaycmp
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 6001600160a01b0381161580159061066857506001600160a01b0381163014
  says: the relay's signature routine accepts only a non-zero recovered address equal to ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayflow
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 87878761170b565b9050611bed81848461268b565b611c0a
  says: the relay function hashes the request and requires the signature routine to pass before going on
  for:
  - what
- id: selfcall
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 5f80306001600160a01b03168a8a604051611c72929190613006565b5f604051808303815f865af1
  says: after the signature check the relay calls the account itself (ADDRESS) with the request's data
  for:
  - what
- id: selfguard
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 33301461072e576040516314e1dbf7
  says: a fund-moving function reverts unless CALLER equals ADDRESS; the same guard opens the other seven non-relay
    entry points
  for:
  - action
  - justification
  - what
- id: erc1271cmp
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 6001600160a01b0381161580159061064d57506001600160a01b03811630145b61065f576001600160e01b0319610668565b630b135d3f60e11b
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address is ADDRESS
  for:
  - evidence-1
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc'
  is: '2411391365268992'
  says: the account holds 0.00241 ETH
  for:
  - what
  - whose
- id: used
  nonce: '0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc'
  is: 2
  says: 'the account has sent transactions: it is in use'
  for:
  - notes
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89d88bad, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified delegate code, read from its bytes: this EIP-7702 account acts on a signed request
    only if it recovers to the account itself, and its other fund-moving functions accept only the account''s own
    calls; it holds 0.00241 ETH, whose owner is left as a question. Re-rated from LOW to INFORMATIONAL (PQ-20),
    a migration notice; a candidate. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay and isValidSignature accept only signatures recovering to the account itself (ecrec, relaycmp, erc1271cmp); other movers need CALLER == ADDRESS (selfguard); delegated (code); whose open"
  claims: "bd13631bec14ebb9fcbd150d2b934c2c89b807e14f8789c6882d4b28245ac483"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: the relay and isValidSignature accept only signatures recovering to the account itself, other movers need CALLER == ADDRESS; whose set to users: an EOA in use holding its own ETH. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "820197e175caf6ca0c65730e27d917c91667ea58cd63a38a549e71c4bc9251ee"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "6d1f0882ab2f23e8b5a2882364b1f4e1d59f7e277dcf6cc824e5be8ab5fff030"
related: []
---

## What happens

This account's delegated logic acts on a signed request only if it recovers to the account itself. Its other fund-moving functions accept calls only from the account itself. As real code, this logic would stop its signatures counting and lock its 0.00241 ETH; an EIP-7702 delegation keeps working.

## Evidence

- [The account's logic](https://etherscan.io/address/0x5d5f27872742a38745e9563f3b02f34982887d7a#code) compares the recovered signer with its own address, for relayed calls and for ERC-1271 checks.
- [The account](https://etherscan.io/address/0x89d88badb85f061b3a1e2c4f7ee218b7a2f9f3dc) holds an EIP-7702 delegation to that logic.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to unverified code (12,409 bytes). The relay function (selector 0xfc0eba29) checks a deadline, requires the caller to be the executor named in the request, refuses a nested relay, builds an EIP-712 hash over chain id and the account's address, and passes it to a routine that requires a 65-byte signature, a low s and v of 27 or 28, calls the ecrecover precompile with all gas and accepts only a non-zero result equal to ADDRESS. It then marks the nonce in a bitmap and calls the account itself with the request's data. The eight state-changing entry points besides the relay (0x32b334ce, 0x46f78df8, 0x844ef3c4, 0xaede9f7a, 0xaf388cdf, 0xb40cc12d, 0xc526dd43, 0xf8f882c9) start with CALLER == ADDRESS. isValidSignature (0x1626ba7e) recovers the same way and returns the magic value only when the signer is ADDRESS. With real code at the account, the precompile returns nothing for it, and the account cannot send transactions itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code at block 26,590,000.
- Ruled out: a stored or second key: the code's only storage reads and writes are the nonce bitmap (nonceUsed and the relay's nonce mark); nothing else is compared with the recovered address.
- Ruled out: an ERC-1271 path to another signer: isValidSignature compares the recovered address with the account's own address only.
- Ruled out: a fixed gas amount for the recovery: both precompile calls pass all remaining gas (GAS before STATICCALL).
- Ruled out: a function that moves funds without the account: every such function starts with CALLER == ADDRESS, and the relay reaches them only through its self-call after the signature check.
- Ruled out: the family's replay 0xf60cdf192fe3dc8d2bf277591021213f3608129783ab864feebe991430472007 is another account's (0x68bfc12aeb120781f9a0a913743b6781cad26d78) and succeeds under EIP-8151; it is not cited for this address.


### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: whose answered: the account is an EOA that has sent transactions and holds its own ETH (used, bal), so whose is users.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 6, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.
