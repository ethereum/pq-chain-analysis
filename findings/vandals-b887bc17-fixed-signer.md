---
id: vandals-b887bc17-fixed-signer
format: 2
title: Vandals sale dies for good if its voucher key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  name: Vandals
  label: Vandals (VANDAL)
  code: bytecode
  code_url: https://etherscan.io/address/0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x768dcbe44b6d931d5709710c50b9c1a333b32e3b'
value:
  usd: 93
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: name-call
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: name()(string)
  is: Vandals
  says: the token's name is Vandals
  for:
  - name
  - what
- id: first-mint
  tx: '0x6a654a61517a1182aec764c24fa82f624afb94f022e0fab1424224c6742e1e61'
  to: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  ok: true
  says: the sale's one real mint succeeded, to this contract, at block 12,025,515
  for:
  - evidence-2
  - what
- id: price
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: getMintPrice(uint256)(uint256)
  args:
  - 1
  is: 51500000000000000
  says: the first mint's price is 0.0515 ETH, the amount its one sale took in
  for:
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  is: 51500000000000000
  says: the contract holds 0.0515 ETH, exactly the first mint's price
  for:
  - evidence-2
  - whose
- id: minted
  storage: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  slot: 13
  is: 1
  says: one token has minted
  for:
  - what
  - whose
- id: cap
  storage: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  slot: 19
  is: 1000
  says: the sale caps at 1,000 tokens
  for:
  - what
- id: next-price
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  data: '0x2380bf71'
  is: '0x00000000000000000000000000000000000000000000000000bc4b381d188000'
  says: the price view still returns the next mint's price (0.053 ETH), so the sale's pricing is live
  for:
  - what
- id: signer-value
  storage: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  slot: 14
  is: '0xa8642cb6d0cb9e6d9fa2f287b008923db2a1c7f8'
  says: 'the voucher key the signatures must recover: 0xa8642cb6d0cb9e6d9fa2f287b008923db2a1c7f8'
  for:
  - evidence-1
  - what
- id: signer-load
  bytecode: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  has: 600e60009054906101000a9004
  says: the runtime code loads the voucher key's slot for the compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  slot: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no proxy and no upgrade through one'
  for:
  - justification
  - what
- id: signer-account
  code: '0xa8642cb6d0cb9e6d9fa2f287b008923db2a1c7f8'
  is: empty
  says: the voucher key's account has no code and no delegation at the block
  for:
  - justification
  - what
- id: replay-voucher
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  data: '0x6074aadd0000000000000000000000000000000000000000000000000000000000003a5a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000011da6ce55ee786953ee2e1b47ae129d93ea38e736d7f4404c65d5cee6e780c2c74a7a5ad69bc4092251cf1b54c7165fc0c340aeea9bad61d5853d04c513be4aa4000000000000000000000000000000000000000000000000000000000000001bb25a356ba75ca57780aeac67a9b1e29ef4868714a64371621a5def3f4e0af414690225e3a7f53e65b65cdc80753387effa5bdab88f5676c4cbcd0ce20e2a9808000000000000000000000000000000000000000000000000000000000000003f68747470733a2f2f617277656176652e6e65742f65444e6e717a347a2d474a33714e6b4b6273787a37356d775f7659452d6676416455634c74544e7a30647700'
  reverts_with: The sender doesn't own the base token
  says: the sale's one real voucher still passes the signature check at the block; it stops at the Hashmask ownership
    check
  for:
  - notes
- id: foreign-sig
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  data: '0x6074aadd0000000000000000000000000000000000000000000000000000000000003a5a00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001d684d1caadc88bf246cf16861168907eae2b16f1fa18a9903d0346122632f0774a7a5ad69bc4092251cf1b54c7165fc0c340aeea9bad61d5853d04c513be4aa4000000000000000000000000000000000000000000000000000000000000001c89f57437ced7c385d5ba783194770a24f305e995c04635be37019c19d8f4e6a7197d8ec434ae5083d41c9b7d6d9b54ca9c4958f77136f08d9ae36fd4a619cf3a000000000000000000000000000000000000000000000000000000000000003f68747470733a2f2f617277656176652e6e65742f65444e6e717a347a2d474a33714e6b4b6273787a37356d775f7659452d6676416455634c74544e7a30647700'
  reverts_with: The message is incorrect
  says: a valid signature from any other account is refused at the compare
  for:
  - what
- id: badhash-probe
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  data: '0x6074aadd0000000000000000000000000000000000000000000000000000000000003a5a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000011da6ce55ee786953ee2e1b47ae129d93ea38e736d7f4404c65d5cee6e780c2c7007a5ad69bc4092251cf1b54c7165fc0c340aeea9bad61d5853d04c513be4aa4000000000000000000000000000000000000000000000000000000000000001bb25a356ba75ca57780aeac67a9b1e29ef4868714a64371621a5def3f4e0af414690225e3a7f53e65b65cdc80753387effa5bdab88f5676c4cbcd0ce20e2a9808000000000000000000000000000000000000000000000000000000000000003f68747470733a2f2f617277656176652e6e65742f65444e6e717a347a2d474a33714e6b4b6273787a37356d775f7659452d6676416455634c74544e7a30647700'
  reverts_with: Message is wrong
  says: the message hash is checked against the tokenId, uri and burn flag before the recovery
  for:
  - notes
- id: erc1271
  selector: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no ERC-1271 path for a key whose account has code
  for:
  - notes
- id: owner-call
  call: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: owner()(address)
  is: '0x768dcbe44b6d931d5709710c50b9c1a333b32e3b'
  says: the owner is 0x768dcbe44b6d931d5709710c50b9c1a333b32e3b, an account that is not the voucher key
  for:
  - notes
- id: base-token
  call: '0xc2c747e0f7004f9e8817db2ca4997657a7746928'
  fn: name()(string)
  is: Hashmasks
  says: the base collection the caller must own a token of is the official Hashmasks contract
  for:
  - evidence-2
- id: sweep
  selector: '0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49'
  fn: retrieveTokens()
  says: an owner-only sweep of the balance is in the code
  for:
  - whose
- id: "who-sends"
  tx: "0x6a654a61517a1182aec764c24fa82f624afb94f022e0fab1424224c6742e1e61"
  to: "0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b887bc17, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Vandals token sale (a Hashmasks voucher minter): the one signed entry Vandalize (0x6074aadd) requires
    the caller''s message hash to equal keccak256(tokenId, uri, burn), recovers with a full-gas ecrecover staticcall
    (no fixed gas) and compares the result against one key stored at slot 14, then mints against the official Hashmasks
    base collection at 0.05 ETH plus 0.0015 per mint. One token of the 1,000 cap has minted, the contract holds
    exactly the first mint''s 0.0515 ETH, the price view still returns the next mint''s price and the key''s account
    is still codeless, so at the block the signed path is idle but open. The row''s original claim (a signer a function
    replaces) was wrong: the author corrected the pattern to fixed-signer — the key slot''s load constant appears
    exactly once in the 14,453 runtime bytes, as the compare''s load; none of the 27 dispatcher selectors writes
    it; there is no proxy, no EIP-1967 slot, no upgradeTo and no ERC-1271 fallback, so the sale dies for good when
    that key''s account takes real code. The row''s LOW became INFORMATIONAL under the migration-notice rubric.
    The refuter agreed after disassembling all 6,882 runtime instructions and re-running 22 checks at the block:
    the real 2021 voucher still passes the signature check and stops only at the Hashmask ownership check, foreign
    signatures and bad hashes refuse at the compare, and the owner-only sweep (owner 0x768dcbe44b6d931d5709710c50b9c1a333b32e3b,
    not the voucher key) moves only the balance. whose and the action stay empty because the key holder and the
    team are not established on chain; both are open questions on the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block; the voucher key has no setter, its account is still codeless and the sale still prices its next mint: idle but open."
  claims: "139f59f2e81437307221c08951dc75dea93c2922e02f6965108cacfa99b97bb0"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vandalize recovers the voucher with ecrecover and compares it with the one stored key no function writes (signer-value, signer-load), no upgrade, proxy or ERC-1271 selector in any form exists, and the sale's pricing and signature check still run at the block."
  claims: "139f59f2e81437307221c08951dc75dea93c2922e02f6965108cacfa99b97bb0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers bring the key's signature and lose the purchase; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "d7d944871fe4bc971417abb0c341a9ae77aea68fd762144452e723c3a6dcce2c"
related: []
---

## What happens

This contract sells Vandals tokens for a payment and a voucher that one stored key signed with ECDSA. No function replaces the key. If its account takes real code, the sale stops for good and buyers can't make it vouch. One of 1,000 tokens is minted; the sale is open.

## Evidence

- In the [runtime code](https://etherscan.io/address/0xb887bc171e85bbc94ad08eef6eacd927c1ff7d49#code), the recovered address is compared with one stored key before the mint.
- The [sale's one real mint](https://etherscan.io/tx/0x6a654a61517a1182aec764c24fa82f624afb94f022e0fab1424224c6742e1e61) paid 0.0515 ETH through a Hashmask voucher; the balance still equals that price.

## Reviewer notes

### Mechanism

Vandalize (selector 0x6074aadd) is the signed entry among the dispatcher's 27 selectors. It requires the caller-supplied message hash to equal keccak256(tokenId, uri, burn), then calls the ecrecover precompile by staticcall with all remaining gas (no fixed 3,000) and requires the recovered address to equal storage slot 14; then ownership of that tokenId on the Hashmasks contract (slot 16), an unvandalized tokenId, and payment of 0.05 ETH plus 0.0015 per mint (the counter in slot 13 is incremented before the price check). The optional burn flag sends the Hashmask to 0xdEaD; the mint uses the caller's uri. The 23 SSTORE sites write the constructor's slots 0-19, the ERC-721 mappings, the counter and the owner slot 12 (transferOwnership, renounceOwnership); the constant for slot 14 appears once, as the compare's load (bytes 600e60009054906101000a9004), so no function writes the key. retrieveTokens() (owner-only) sweeps the balance to the payout address (slot 15). No delegatecall, no selfdestruct, no EIP-1967 slot, no upgradeTo: only a new deployment replaces the key. The signature recovers the caller-supplied digest. Under EIP-8151 an EIP-7702 delegation at the key still recovers; real code at it makes the recovery return nothing and every call revert at the compare, with no way to set a new key. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a key that takes code: the final and legacy isValidSignature selectors are absent from the runtime code (check erc1271).
- Ruled out: The row's old claim that a function can replace the key: every SSTORE in the runtime code writes the ERC-721 mappings, the mint counter or the owner slot; nothing writes slot 14, and there is no upgrade path (checks no-upgrade, no-proxy).
- Ruled out: A signature-rechecked finding: the voucher signature is checked and consumed in the same call; nothing signed is stored and re-checked later.
- Ruled out: A closed sale: one token of the 1,000 cap has minted and the price view still returns the next price, so the signed path is open (checks minted, cap, next-price).

### Questions

- Which team runs this sale: no verified source, on-chain call or explorer page names one, so the card's project stays unset.
- Who holds the voucher signer key (0xa8642cb6d0cb9e6d9fa2f287b008923db2a1c7f8): the action is left empty because it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
