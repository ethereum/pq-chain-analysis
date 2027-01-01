---
id: contract-e87e2514-fixed-signer
format: 2
title: Green-list mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; the mint then reverts and the key cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe87e25142f5c97b63476e17df370947a58302d78'
  code: bytecode
  code_url: https://etherscan.io/address/0xe87e25142f5c97b63476e17df370947a58302d78#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code; this contract cannot replace its signer, so a new deployment
  is the way to change it.
evidence_level: bytecode
checks:
- id: signer
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: signer()(address)
  is: '0x17eee3a8a0a6d71736e80bc2219e3a0fbacaa823'
  says: signer() returns the key the code compares recovered addresses with
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0xe87e25142f5c97b63476e17df370947a58302d78'
  slot: 2
  is: '0x00000000000000000000000017eee3a8a0a6d71736e80bc2219e3a0fbacaa823'
  says: the signer is stored in slot 2
  for:
  - action
  - evidence-1
  - what
- id: signer-eoa
  code: '0x17eee3a8a0a6d71736e80bc2219e3a0fbacaa823'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x17eee3a8a0a6d71736e80bc2219e3a0fbacaa823'
  is: 0
  says: the signer's account has sent no transaction at the block
  for:
  - evidence-2
- id: owner
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: owner()(address)
  is: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
  says: owner() returns the owner account
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
  is: 280
  says: the owner's account has sent 280 transactions, so it is live
  for:
  - evidence-3
- id: window-green
  storage: '0xe87e25142f5c97b63476e17df370947a58302d78'
  slot: 10
  is: '0x00000000000000000000000000000000000000000000000000000000623160c0'
  says: the green mint window starts at 1647403200 (16 March 2022 00:00 UTC)
  for:
  - what
- id: window-public
  storage: '0xe87e25142f5c97b63476e17df370947a58302d78'
  slot: 11
  is: '0x000000000000000000000000000000000000000000000000000000006231ed60'
  says: the public mint (the green window's end) starts at 1647439200 (16 March 2022 10:00 UTC)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is later than both window start times
  for:
  - what
- id: mint-green
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: mint_green(uint256,(address,uint256,bytes))
  says: the code exposes mint_green, the signed green-list mint
  for:
  - evidence-1
  - what
- id: mint-green-closed
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  data: '0x4c289dc700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Public mint already started
  says: mint_green reverts at the block because the mint window has ended
  for:
  - what
- id: zeroed-output
  bytecode: '0xe87e25142f5c97b63476e17df370947a58302d78'
  has: '6000808552'
  says: the code stores a zero word before the precompile call, so an empty recovery leaves zero in the output word
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  bytecode: '0xe87e25142f5c97b63476e17df370947a58302d78'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code STATICCALLs precompile 1 (ecrecover) forwarding GAS
  for:
  - evidence-1
  - what
- id: compare-signer
  bytecode: '0xe87e25142f5c97b63476e17df370947a58302d78'
  has: 516002546001600160a01b03908116911614
  says: the code loads the recovery result and compares it with the signer in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: invalid-secret
  bytecode: '0xe87e25142f5c97b63476e17df370947a58302d78'
  has: 70125b9d985b1a590811d3481cd958dc995d
  says: the code carries the Invalid GM secret revert string
  for:
  - what
- id: no-1271
  bytecode: '0xe87e25142f5c97b63476e17df370947a58302d78'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: no-set
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - justification
  - what
- id: no-set2
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: setSignerAddress(address)
  absent: true
  says: the code has no setSignerAddress function
  for:
  - action
  - what
- id: no-update
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
  - what
- id: no-upgrade2
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - what
- id: setgm-present
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: setGM(uint256)
  says: the code exposes setGM, which writes the green mint start
  for:
  - evidence-3
  - what
- id: setpm-present
  selector: '0xe87e25142f5c97b63476e17df370947a58302d78'
  fn: setPM(uint256)
  says: the code exposes setPM, which writes the public mint start
  for:
  - evidence-3
  - what
- id: setgm-owner
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  data: '0x82ce5d090000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
  is: 0x
  says: the owner can call setGM
  for:
  - evidence-3
  - what
- id: setgm-stranger
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  data: '0x82ce5d090000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: onlyAdmin = no entry
  says: 'a stranger''s setGM reverts: only the owner can reopen the window'
  for:
  - notes
- id: setpm-owner
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  data: '0xdea1bac00000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc0f93a215ec07071c5f5a0911649f962dc671f4b'
  is: 0x
  says: the owner can call setPM
  for:
  - evidence-3
  - what
- id: setpm-stranger
  call: '0xe87e25142f5c97b63476e17df370947a58302d78'
  data: '0xdea1bac00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: onlyAdmin = no entry
  says: 'a stranger''s setPM reverts: only the owner can reopen the window'
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151 (amended): real code recovers nothing unless its own code vouches in the same transaction'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e87e2514, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: question: the bytecode does settle what the signature check compares when recovery returns no
    address: 0 against the stored signer (see answer). Verified source is not needed for this comparison. The question
    should be closed, and the card should state the mechanism with the checks below.; question: the signer is fixed
    in storage slot 2 with no SSTORE to it, and the contract is not a proxy, so a card that says the key can be
    replaced by nobody but a redeployment would be right. The card still ne (the card was edited after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code (bytecode), candidate: dispatcher exposes mint_green (0x4c289dc7), signer() (0x238ac933),
    owner() (0x8da5cb5b), setGM (0x82ce5d09), setPM (0xdea1bac0), and no signer setter or upgrade selector. mint_green
    zeroes the output word before the ecrecover STATICCALL and compares the recovered address with slot 2, reverting
    Invalid GM secret on mismatch; an empty recovery leaves zero and the mint reverts. Signer 0x17ee is fixed in
    slot 2 (no SSTORE writes it; no setter), EOA nonce 0; owner 0xc0f9 EOA nonce 280 can reopen the green window
    via setGM/setPM (onlyOwner). Window slots 10/11 ended 16 March 2022 and mint_green reverts at the block. Minters
    submit vouchers and cannot make the signer vouch: unfixed third-party, INFORMATIONAL, impact liveness. Refuter
    objected that the question was unwarranted because the bytecode settles the comparison; reader corrected the
    draft to a finding with bytecode checks, re-verified and settled kept candidate.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold for unverified code at the block: signer() is 0x17ee (slot 2, EOA nonce 0), owner is 0xc0f9 (EOA nonce 280), mint_green (0x4c289dc7) zeroes the output word, STATICCALLs ecrecover, compares with slot 2, and reverts Invalid GM secret when false; no signer setter or upgrade selector; window slots 10/11 ended in 2022 and setGM/setPM let the owner reopen; unfixed: third-party is right. Candidate because the code is unverified."
  claims: "c68cb28fba1d6ab19ad8919663b9879cca625559a1eecce08818f7a58e67e131"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint_green compares the recovered address with the signer in slot 2, and no function replaces it; the window ended in 2022 and only the live owner can reopen it."
  claims: "7d430bd08ef72099646eb430bef8aba56262640692292b459aebba9a87acd9df"
related: []
---

## What happens

Green-list mint checks an ECDSA signature against one signer set at deployment; nothing replaces it. If the signer's account takes real code, recovery returns nothing and the mint reverts. Minters submit vouchers and cannot make the signer vouch. The window ended in 2022; the owner can reopen it.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xe87e25142f5c97b63476e17df370947a58302d78#code): mint_green recovers the voucher with ecrecover and compares it with the signer in slot 2.
- [The signer's account](https://etherscan.io/address/0x17eeE3A8A0a6d71736e80bc2219E3A0FbacAA823) has no code and has sent no transaction at the block.
- [The owner](https://etherscan.io/address/0xc0f93A215Ec07071C5F5A0911649f962dc671F4b) is an account with 280 transactions; setGM and setPM reopen the mint window.

## Reviewer notes

### Mechanism

The runtime code is unverified. The dispatcher exposes mint_green(uint256,(address,uint256,bytes)) (0x4c289dc7), signer() (0x238ac933), owner() (0x8da5cb5b), setGM(uint256) (0x82ce5d09) and setPM(uint256) (0xdea1bac0), with no signer setter or upgrade selector. mint_green checks the window against slots 10 and 11 (slots 10 and 11: 1647403200 and 1647439200, 16 March 2022), compares the tuple's first address with msg.sender (reverts 'Invalid FROM field'), enforces the green limit, then calls an internal verify routine. That routine stores a zero word before the precompile call (6000808552 at 0x0e48), STATICCALLs address 1 with GAS, and compares the returned word masked to an address with slot 2 masked to an address (600254 at 0x0ea5, then the mask and EQ); mint_green reverts 'Invalid GM secret' when false. An empty recovery therefore leaves zero, differs from the non-zero signer in slot 2, and the mint reverts. No SSTORE writes slot 2: the SSTOREs write slot 0 (owner), the green and public minted mappings (slots 3, 4), and the window starts (slots 10, 11). At the block the signer is 0x17ee (no code, nonce 0) and the owner is 0xc0f9 (no code, nonce 280). mint_green reverts 'Public mint already started' at the block; the owner can call setGM and setPM (onlyOwner; a stranger reverts 'onlyAdmin = no entry') to set new start times. Unfixed, third-party: the minter supplies the voucher, and mint_green calls nothing on the signer, so the minter cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: no isValidSignature selector (1626ba7e) in the runtime code.
- Ruled out: A function that replaces the signer: no setSigner, setSignerAddress, updateSigner, upgradeTo or upgradeToAndCall selector in the runtime code, and no SSTORE writes slot 2.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards GAS.
- Ruled out: A vouch by the signer: mint_green calls nothing on the signer, and the minter's transaction cannot run the signer's code.
- Ruled out: A closed path: the green mint window ended in March 2022, but the owner can call setGM and setPM to set new start times, so the path is dormant, not closed for good.
- Ruled out: The public mint (selector 0x4bbcd31c) checks no signature; it is a different path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
