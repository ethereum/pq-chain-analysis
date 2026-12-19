---
id: curiousco-46a5a862-rotate-signer-before-migrating
format: 2
title: CuriousCo presale signer key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  name: CuriousCo
  code: bytecode
  code_url: https://etherscan.io/address/0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37#code
  copies: 1
  admin: '0x6e48daacf09db379e5894b9fefccf6e09a907262'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Set a new whitelist signer with setWhitelistSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: name()(string)
  is: CuriousCo
  says: the contract names itself CuriousCo
  for:
  - name
- id: wl-revert
  bytecode: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  has: 7f55736572206973206e6f74206f6e2077686974656c697374
  says: the code holds the revert reason 'User is not on whitelist' that the presale mint gives when the recovered
    address is not the stored signer
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code carries OpenZeppelin''s ECDSA recovery (its ''ECDSA: invalid signature'' reason)'
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - notes
- id: signer
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: whitelistSigner()(address)
  is: '0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3'
  says: the stored whitelist signer is set
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: owner
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: owner()(address)
  is: '0x6e48daacf09db379e5894b9fefccf6e09a907262'
  says: the owner is this account
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x6e48daacf09db379e5894b9fefccf6e09a907262'
  min: 16
  says: the owner account has sent transactions and is not a dead address
  for:
  - action
  - evidence-2
- id: set-signer-owner
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  data: '0xd3381438000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6e48daacf09db379e5894b9fefccf6e09a907262'
  is: 0x
  says: setWhitelistSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-other
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  data: '0xd3381438000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused
  for:
  - evidence-2
  - justification
  - what
- id: presale-end
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: preSalesEndTime()(uint256)
  is: 1685386799
  says: the presale window ended on 2023-05-29
  for:
  - evidence-3
  - what
- id: presale-off
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the presale is not active at the block
  for:
  - evidence-3
  - what
- id: reopen-owner
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  data: '0xed39039b000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006b0cc900'
  from: '0x6e48daacf09db379e5894b9fefccf6e09a907262'
  is: 0x
  says: setPreSalesTime with a future window succeeds when the owner calls it
  for:
  - evidence-3
  - what
- id: reopen-other
  call: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  data: '0xed39039b000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006b0cc900'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused
  for:
  - evidence-3
  - what
- id: cap-custom
  storage: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  slot: '0x0f'
  is: 48
  says: the first sales counter in the cap sum is 48
  for:
  - notes
- id: cap-pre
  storage: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  slot: '0x10'
  is: 43
  says: the presale counter is 43
  for:
  - notes
- id: cap-public
  storage: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  slot: '0x11'
  is: 2130
  says: the public sale counter is 2130
  for:
  - notes
- id: gas-all
  bytecode: '0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37'
  has: 5afa
  says: the recovery's static call passes all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46a5a862, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CuriousCo (unverified, read from bytecode, stays a candidate): both signed presale mints recover
    with plain ecrecover (all gas) against the stored whitelistSigner (no code), no ERC-1271 selector in either
    form. The owner (no code, nonce 16) can replace it with setWhitelistSigner and reopen the presale with setPreSalesTime;
    one token is still mintable under the presale cap, and the public mint is at its limit. Migration notice under
    PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale mints compare the ECDSA recovery to whitelistSigner ('User is not on whitelist'); owner-only setWhitelistSigner and setPreSalesTime succeed; card states the presale is dormant"
  claims: "8fc16a6ebc9789b7fea5d1bc09baace339c5f4164eb1beb9398cd781b1a4e593"
related: []
---

## What happens

CuriousCo's NFT presale mints for a buyer when a stored whitelist key has signed for them; the owner can replace that key. The presale ended in May 2023 and the owner can reopen it. If the key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37#code) recovers the buyer's signature with ECDSA and reverts "User is not on whitelist" unless it is the stored signer.
- [setWhitelistSigner](https://etherscan.io/address/0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37#code) succeeds when the owner calls it and reverts for anyone else; the owner account is live.
- The [presale](https://etherscan.io/address/0x46a5a862c493d0111f7aa512ced35ac3bd2fdc37#code) ended on 29 May 2023; setPreSalesTime from the owner succeeds, so it can reopen.

## Reviewer notes

### Mechanism

Unverified ERC721A NFT (name CuriousCo, symbol CCO). Two payable presale mints (selectors 0x9e47efb8 and 0xff7fb001, (uint256,bytes)) check the presale window (preSalesStartTime/preSalesEndTime), build an EIP-712 digest for msg.sender, recover the signature with OpenZeppelin ECDSA (STATICCALL to the precompile with all remaining gas), and revert 'User is not on whitelist' unless the recovered address equals whitelistSigner. setWhitelistSigner (0xd3381438) is onlyOwner and stores a new signer; setPreSalesTime (0xed39039b) is onlyOwner and resets the window. At the block the signer is 0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3 (an account with no code and nonce 0, so an off-chain signing key), the owner is the account 0x6e48daacf09db379e5894b9fefccf6e09a907262 (nonce 16), the presale window closed 2023-05-29 and the public sale is active. The sales cap in code is preSales+public+custom counts plus quantity at most 2222; the counts read 43+2130+48 = 2221, so one more token still fits, and the presale cap (1000) is far from reached.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the selector 0x1626ba7e nor the shifted form 0b135d3f is in the code.
- Ruled out: a fixed gas amount: both recovery STATICCALLs pass GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself; there are no replays for this code.
- Ruled out: path closed for good: the presale window ended in 2023, but the live owner can reset it with setPreSalesTime, and the sales cap leaves one token (counts 43, 2130 and 48 against 2222).
- Ruled out: a direct-call alternative: the public sale (publicSalesMint) needs no signature and is active, and the owner can gift tokens without one; only the presale discount path needs the signer.
- Ruled out: 0xe53e3a04 is a view that returns the recovered address and changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
