---
id: utila7702delegate-78f4564b-7702-own-key-only
format: 2
title: Account's funds lock if it takes Utila's delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  name: Utila7702Delegate
  project: utila
  code: bytecode
  code_url: https://etherscan.io/address/0x78f4564bf45254c1d29b65180b1949f372a812f8#code
  copies: 3804
  family: '0x2714d657486e17813fce7587a04d197e224e3dcf35b860667db18fe7c774af37'
value:
  usd: 1253629
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  is: delegation
  target: '0x242e809094f7fa83763119988d84e4f4d9528713'
  says: the account's code is an EIP-7702 delegation to 0x242e...8713
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  is: 222
  says: the account has nonce 222
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  is: '334640083032852889641'
  says: the account holds 334.64 ETH
  for:
  - evidence-3
  - whose
- id: cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  is: '1000061207'
  says: the account holds 10.00061207 cbBTC
  for:
  - evidence-3
  - whose
- id: domain
  call: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Utila7702Delegate
  - '1'
  - '1'
  - '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's EIP-712 domain names Utila7702Delegate, version 1
  for:
  - name
  - what
- id: ownkey-a
  bytecode: '0x242e809094f7fa83763119988d84e4f4d9528713'
  has: 306001600160a01b0316610992
  says: the signed execute pushes the account's own address before recovering the signature (pc 0x949)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownkey-b
  bytecode: '0x242e809094f7fa83763119988d84e4f4d9528713'
  has: 5b6001600160a01b0316146109d2576040517f8baa579f
  says: the recovered address must equal the account's own address, else InvalidSignature (pc 0x992)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prec
  bytecode: '0x242e809094f7fa83763119988d84e4f4d9528713'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas (pc 0x131e)
  for:
  - evidence-1
  - what
- id: foreign
  call: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  data: '0x2a500c11000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004109196c9b3816d85e856b124ecd4736a6b09bb968bbe084db1ac86cf5ab37d94b3d5cf1759aff01bd204197ca059e5ad5abb16344bac6fd4b964ea266025b6eac1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a batch signed by another key reverts InvalidSignature at the account
  for:
  - evidence-1
  - what
- id: selfcall
  call: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  fn: execute((address,bytes,uint256)[])()
  args:
  - - - '0x1111111111111111111111111111111111111111'
      - 0x
      - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x14d4a4e8'
  says: the unsigned execute reverts OnlySelf for any other caller
  for:
  - evidence-2
  - what
- id: selfnonce
  call: '0x78f4564bf45254c1d29b65180b1949f372a812f8'
  fn: invalidateNonce(uint192,uint64)()
  args:
  - '0'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x14d4a4e8'
  says: invalidateNonce reverts OnlySelf for any other caller
  for:
  - what
- id: selfonly
  bytecode: '0x242e809094f7fa83763119988d84e4f4d9528713'
  has: 3330146106d25760405163029a949d60e31b81526004
  says: the unsigned batch starts by requiring the caller to be the account itself (pc 0x6b3)
  for:
  - evidence-2
- id: no1271
  selector: '0x242e809094f7fa83763119988d84e4f4d9528713'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: no4337a
  selector: '0x242e809094f7fa83763119988d84e4f4d9528713'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - evidence-2
  - what
- id: no4337b
  selector: '0x242e809094f7fa83763119988d84e4f4d9528713'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
  for:
  - evidence-2
  - what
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-78f4564b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: 222 is the account''s nonce, which counts sent transactions plus applied EIP-7702
    authorizations; the account holds a delegation, so it has sent at most 221 transactions. Say ''has nonce 222''
    (as the filed Utila card 0x75f9...8439 was corrected to say), not ''has sent 222 transactions with its key'';
    the nonce check''s says line needs the same change. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 222; 334.64 ETH, 10.0006 cbBTC) delegated to the unverified 0x242e...8713,
    named Utila7702Delegate v1 by the account''s eip712Domain and sharing the verified Utila builds'' storage namespace
    (bytecode evidence, candidate). The signed batch accepts a signature only when the recovery (precompile 1, all
    gas) equals the account itself; the unsigned execute and invalidateNonce run only for the account; no ERC-1271
    or ERC-4337 entry. Re-rated LOW -> INFORMATIONAL PQ-20 notice, impact funds-locked. Consistent with the filed
    Utila cards. Refuter disagreed only on ''has sent 222 transactions with its key'' (a nonce also counts applied
    EIP-7702 authorisations): the reader changed it to ''has nonce 222'', in the sentence and the nonce check, as
    on the Utila 0x75f9 card, and resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account's logic compares the address ECDSA recovers with the account itself and refuses a batch signed by another key. All 17 checks re-ran ok on the node at block 26,438,999."
  claims: "bce646f8b1ebb8d21949f69f72750c0e2713df75678838471ac3a5c68cb4db1a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed execute requires the recovered address == ADDRESS (bytecode, foreign call reverts InvalidSignature); unsigned execute and invalidateNonce revert OnlySelf; no 1271/4337; node backs balances"
  claims: "a6a06a8c900909a63d8994d33539eb89c452122667eed896faf998fa2edd57c6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 165 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "0b89790e5758da5f3f1a4b5a9ef18aa4887ed2b7f024e30afeb03ebe6a4852aa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 3,804, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "4e4fa9ad4ec1a7a903d85a9e06addf1806c8bdbad8e14910625d6bf5ea137ece"
related: []
---

## What happens

This account runs Utila's delegate logic through an EIP-7702 delegation, which keeps working. Its signed batches count only if ECDSA recovers the account itself; the unsigned batch runs only for its own calls. As real code it could not sign or send: its funds lock.

## Evidence

- The [account's logic](https://etherscan.io/address/0x242e809094f7fa83763119988d84e4f4d9528713#code) compares the address ECDSA recovers with the account itself and refuses a batch signed by another key.
- The logic has no ERC-1271 or ERC-4337 entry, and its [unsigned batch](https://etherscan.io/address/0x78f4564bf45254c1d29b65180b1949f372a812f8) reverts for any caller but the account.
- The [account](https://etherscan.io/address/0x78f4564bf45254c1d29b65180b1949f372a812f8) holds 334.64 ETH and 10.0006 cbBTC and has nonce 222.

## Reviewer notes

### Mechanism

EOA (nonce 222) whose code is the EIP-7702 indicator to 0x242e...8713, unverified; at the account eip712Domain names Utila7702Delegate, version 1. It is an earlier build than the verified Utila delegates 0x03a4...7795 and 0x5ac4...ec4c: same execute, getNonce, invalidateNonce and token-receiver selectors, but no isValidSignature, aggregate3 or executeIfDelegated. Signed execute (0x2a500c11) checks deadline, optional origin/sender lists and the keyed nonce, then at pc 0x949 pushes ADDRESS, recovers the EIP-712 digest with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all gas, pc 0x131e) and at pc 0x992 requires the recovered address to equal it, else InvalidSignature (0x8baa579f). A batch signed by another key reverts InvalidSignature at the account. execute(Call[]) (0x760f2a0b) and invalidateNonce (0x6aa61d39) start with CALLER == ADDRESS, else OnlySelf (0x14d4a4e8). Unknown selectors stop. As real code ecrecover returns nothing for the account's address and EIP-3607 stops it sending, so neither path can run: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,805 addresses run this code.
- Ruled out: a stored key or co-signer: the recovered address is compared with ADDRESS (pc 0x949, 0x992), not a storage value.
- Ruled out: erc1271: isValidSignature is absent from this code, so no other signer can be asked.
- Ruled out: direct-path: execute(Call[]) and invalidateNonce revert OnlySelf for any caller but the account, which as real code cannot send.
- Ruled out: fixed-gas-recovery: the recovery is a STATICCALL with all remaining gas (pc 0x1333).
- Ruled out: breaks-by-itself: the family has no replays; the account's signed-execute nonce is 0 (never used), and its 222 transactions are its own.
- Ruled out: unused-implementation: a live account (nonce 222, 334.64 ETH); the other 3,804 accounts on this code are their own rows.
- Ruled out: consistency: the filed Utila cards (utila7702delegate-75f91106, -ecd7053a) on later verified builds reach the same own-key notice; the old card on this address rated it LOW/liveness, re-rated to the notice by the reader's ruling.
- Copies (#3670): 3,804 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 3,805 -> 165, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 165 -> 3,804, every account on the delegate at the block (#4188).
