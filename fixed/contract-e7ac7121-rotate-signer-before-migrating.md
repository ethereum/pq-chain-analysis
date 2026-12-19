---
id: contract-e7ac7121-rotate-signer-before-migrating
format: 2
title: Store's signed token sales stop if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; Crypton's CEO, COO or CFO can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7ac71215f189e9abfae134e838110661fe046e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Crypton's CEO, COO or CFO calls setSigner with a new key before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: token
  storage: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  slot: 0
  is: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  says: the store's token contract, which setSigner asks for its roles
  for:
  - evidence-2
  - what
- id: token-name
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: name()(string)
  is: Crypton
  says: the token is Crypton
  for:
  - what
- id: held
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe7ac71215f189e9abfae134e838110661fe046e6'
  is: 60
  says: the store holds 60 Crypton tokens
  for:
  - what
- id: price
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  fn: inventory(uint256)(uint256)
  args:
  - 85486
  is: 40000000000000000
  says: a listed token costs 0.04 ETH
  for:
  - what
- id: ether
  bytecode: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  has: 4475616c53746f72653a20696e73756666696369656e74206574686572
  says: 'the signed sale refuses too little ETH (''DualStore: insufficient ether'')'
  for:
  - what
- id: recover
  bytecode: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is prefixed as an Ethereum signed message before recovery
  for:
  - evidence-1
- id: gasall
  bytecode: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  has: 602081039080840390855afa
  says: the recovery staticcall forwards all remaining gas
  for:
  - justification
- id: cmp
  bytecode: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  has: 5b6000600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614905091905056
  says: the recovered address is compared with the address in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: slot-signer
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  fn: signer()(address)
  is: '0x8ba90fca085abd79d491671d4fe7677ce8821176'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x8ba90fca085abd79d491671d4fe7677ce8821176'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0x8ba90fca085abd79d491671d4fe7677ce8821176'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: no-1271
  selector: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - what
- id: no-1271-old
  selector: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - what
- id: rot
  bytecode: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  has: 5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSigner writes the new address into slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-ceo
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x478dffb99f3c7c1b516464e37cf2d49d259b71e2'
  is: ''
  says: setSigner succeeds from Crypton's CEO
  for:
  - action
  - evidence-2
  - justification
- id: set-coo
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa61934faf9e176ad7e6b4dca15039b9ee3870144'
  is: ''
  says: setSigner succeeds from Crypton's COO
  for:
  - action
  - evidence-2
  - justification
- id: set-cfo
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x67c7851d8813eaad0b0373f2c801704072481ef5'
  is: ''
  says: setSigner succeeds from Crypton's CFO
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: setSigner refuses another caller
  for:
  - evidence-2
- id: ceo
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: ceoAddress()(address)
  is: '0x478dffb99f3c7c1b516464e37cf2d49d259b71e2'
  says: Crypton's CEO
  for:
  - action
  - evidence-2
  - justification
- id: coo
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: cooAddress()(address)
  is: '0xa61934faf9e176ad7e6b4dca15039b9ee3870144'
  says: Crypton's COO
  for:
  - action
  - evidence-2
  - justification
- id: cfo
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: cfoAddress()(address)
  is: '0x67c7851d8813eaad0b0373f2c801704072481ef5'
  says: Crypton's CFO
  for:
  - action
  - evidence-2
  - justification
- id: bad-sig
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0xf0610ec30000000000000000000000000000000000000000000000000000000000014dee000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'DualStore: signature invalid'
  says: buyWithSignature reaches the signer check with no pause before it
  for:
  - what
- id: buy-server
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0xcce7ec13000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000014dee'
  from: '0x3f476ac62b797fc5f97f379aea917d3a8d04a62f'
  is: ''
  says: the server can send an inventory token without a signature
  for:
  - what
- id: buy-other
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0xcce7ec13000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000014dee'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'DualStore: caller is not the server'
  says: only the server can call buy
  for:
  - what
- id: wd-cfo
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x5fd8c710'
  from: '0x67c7851d8813eaad0b0373f2c801704072481ef5'
  is: ''
  says: the CFO can withdraw the store's ETH
  for:
  - whose
- id: wd-other
  call: '0xe7ac71215f189e9abfae134e838110661fe046e6'
  data: '0x5fd8c710'
  from: '0x478dffb99f3c7c1b516464e37cf2d49d259b71e2'
  reverts: true
  says: another caller, even the CEO, cannot withdraw it
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7ac7121, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the store is dormant (no signed sale since block 16,653,046 in early 2023, 0 calls in
    90 days); the card should say so instead of describing a running sale; action: empty; it should say: have Crypton''s
    CEO, COO or CFO call setSigner with a new key before the signer key''s account takes code (the card was edited
    after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Signed token sales compare the recovered signer with slot 2, no ERC-1271; Crypton''s CEO, COO
    or CFO can replace it with setSigner, and the server key can still hand out tokens directly. Refuter objected
    that the card read as a running sale and lacked an action; the reader stated the store is idle since early 2023
    and set the action to rotate the key. After the card check, the reader dropped the evidence line claiming a
    traced signed purchase, which its check could not show. INFORMATIONAL PQ-17 migration notice; candidate because
    judged from bytecode.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: cmp/slot-signer show buyWithSignature compares the recovery with slot 2, no-1271/no-1271-old absent, set-ceo/coo/cfo rotate it, set-other reverts"
  claims: "b9fba99a21038d575be9508edacd2ddd61c41968d202599d6cbb16692744b065"
related: []
---

## What happens

This idle store (no signed sale since early 2023) sells its 60 Crypton tokens for ETH to buyers with its signer's signature. If that key's account takes real code, those sales fail until it is replaced; EIP-7702 delegation keeps working. The server key can still hand out tokens directly.

## Evidence

- The [code](https://etherscan.io/address/0xe7ac71215f189e9abfae134e838110661fe046e6#code) recovers the buyer's signature with ECDSA and compares it with the stored [signer](https://etherscan.io/address/0x8ba90fca085abd79d491671d4fe7677ce8821176).
- [setSigner](https://etherscan.io/address/0xe7ac71215f189e9abfae134e838110661fe046e6#code) replaces the key when Crypton's CEO, COO or CFO calls it; others are refused.

## Reviewer notes

### Mechanism

Unverified code; read from its bytecode. buyWithSignature(tokenId, expiry, sig) hashes tokenId, expiry, the caller and the store, prefixes it as an Ethereum signed message, recovers the signer with the precompile (all gas forwarded) and requires it to equal the address in slot 2 (signer(), 0x8ba9...1176, no code, nonce 0); else it reverts 'DualStore: signature invalid'. It then requires the expiry not passed and msg.value at least the token's listed price (0.04 ETH for token 85486), refunds the excess, transfers the token from its inventory and removes it from the list. No pause guard precedes the signature check: a call with a bad signature reaches it. setSigner(address) asks the token in slot 0 (Crypton, CTN) for cooAddress, ceoAddress and cfoAddress, requires the caller to be one of them, refuses the zero address and writes slot 2. buy(address,uint256) lets the server (slot 1) send an inventory token without a signature. withdrawBalance sends the whole ETH balance to the CFO.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: A gas amount fixed in the code: the recovery forwards all remaining gas, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: A closed path: the store holds 60 tokens, lists a price, has no pause on the signed path, and a server-sent buy succeeds at the block.
- Ruled out: A key already gone: the signer has no code and a nonce of 0 (never sent a transaction), so it is presumed live; the dossier's 18 recoveries (last at block 16,653,046) all returned this address.
- Ruled out: Who can rotate: the CEO, COO and CFO of the Crypton token are accounts without code with nonces 4, 2,772 and 20; each can call setSigner at the block.
- Ruled out: Use: the dossier shows no calls in the 90 days before the block; the store is dormant but open.

### Questions

- Who holds the signer key 0x8ba90fca085abd79d491671d4fe7677ce8821176? Nothing on chain names it, so the action is left empty; if it is the Crypton team's, the action is to replace it with setSigner before that account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
