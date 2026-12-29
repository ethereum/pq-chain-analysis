---
id: contract-11c1f963-signer-upgrade-only
format: 2
title: "Buyers who paid can't get their token if the sale's one signer takes real code"
status: confirmed
severity: HIGH
justification: "If the key takes real code, buyers who paid can't get their token; only an upgrade by the live owner prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  code: bytecode
  code_url: https://etherscan.io/address/0x11c1f963bdc4dcf86ac009adcc3311df0be7684a#code
  proxy_of: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  copies: 2
  family: a667cc8c1f06f78f9ce8b3489fda9299
  upgradeable: 'yes'
  admin: '0x117972bce574ec4df255075affb837dcfa5a7600'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Upgrade the contract to trust another signer before the signer key's account, also the owner, moves to real code."
evidence_level: bytecode
checks:
- id: actor
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: "the owner that can upgrade is a plain key"
  for: [justification, action, notes]
- id: sig
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 751cda59db985d1d5c99481b9bdd081d995c9a599a5959
  says: "the code holds the text 'signature not verified', shifted by two bits"
  for:
  - evidence-1
  - justification
  - what
- id: sigload
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 610163546108c7
  says: the claim loads the signer from storage slot 0x163 and passes it to the signature check
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the eth_sign prefix, an ECDSA personal signature
  for:
  - evidence-1
  - what
- id: gasall
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the ecrecover precompile (address 1) forwards all remaining gas
  for:
  - notes
- id: xfer
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: '6101655461016354'
  says: the claim loads the token address and the signer, then transfers the token from the signer
  for:
  - what
- id: erc1271
  selector: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - notes
- id: nosetter
  selector: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner(address) function
  for:
  - what
- id: signer
  call: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  fn: signer()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the stored signer key
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  fn: owner()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  call: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  fn: upgradeTo(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  storage: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so the initializer that sets the signer cannot run again
  for:
  - what
- id: total
  call: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  fn: totalMinted()(uint256)
  is: '0'
  says: nobody has bought, so no claim index is recorded
  for:
  - evidence-3
  - justification
  - what
- id: tokens
  call: '0x11c1f963bdc4dcf86ac009adcc3311df0be7684a'
  fn: tokens()(address)
  is: '0x66d7345ce9e4ed804bc311e1c491240ab45d122f'
  says: the token address the claim transfers from
  for:
  - evidence-3
  - what
- id: tokcode
  code: '0x66d7345ce9e4ed804bc311e1c491240ab45d122f'
  is: empty
  says: the token address has no code, so the transfer in a claim reverts
  for:
  - evidence-3
  - justification
  - what
- id: "who-sends"
  call: "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a"
  data: "0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid mint index"
  says: "an account with no role reaches the claim, which stops only because nothing was bought"
  for:
  - what
  - justification
  - notes
- id: owner-nonce
  nonce: "0x117972bce574ec4df255075affb837dcfa5a7600"
  is: 69
  says: "the owner and signer key has sent 69 transactions"
  for: [justification, action, notes]
- id: claim-signed
  call: "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a"
  data: "0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041396a0fe2f8f196a4e1178eb81826a40849ba9fa299853533ab97f35716952bd02b565329f3259e2c45ae07f34ca689f1338b2b15cf2caa808fd08ca1a3e1b7a41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a":
      stateDiff:
        "0x4e2e8dc11854ba96b89d7baf4f2af7d5c711a6e6fa36daeed62dcc18e2c3ef2c": "0x0000000000000000000000007777777777777777777777777777777777777777"
        "0x000000000000000000000000000000000000000000000000000000000000015f": "0x0000000000000000000000000000000000000000000000000000000000000005"
        "0x0000000000000000000000000000000000000000000000000000000000000163": "0x00000000000000000000000068923ee12360bccbc36284e4e38762001a51dacd"
    "0x66d7345ce9e4ed804bc311e1c491240ab45d122f":
      code: "0x00"
  is: "0x"
  says: "with a buyer recorded and a test key stored as the signer, a claim that key signed goes through"
  for: [what, evidence-1, justification, notes]
- id: claim-refused
  call: "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a"
  data: "0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041396a0fe2f8f196a4e1178eb81826a40849ba9fa299853533ab97f35716952bd02b565329f3259e2c45ae07f34ca689f1338b2b15cf2caa808fd08ca1a3e1b7a41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a":
      stateDiff:
        "0x4e2e8dc11854ba96b89d7baf4f2af7d5c711a6e6fa36daeed62dcc18e2c3ef2c": "0x0000000000000000000000007777777777777777777777777777777777777777"
        "0x000000000000000000000000000000000000000000000000000000000000015f": "0x0000000000000000000000000000000000000000000000000000000000000005"
    "0x66d7345ce9e4ed804bc311e1c491240ab45d122f":
      code: "0x00"
  reverts_with: "signature not verified"
  says: "with the real signer stored, the same claim is refused: signature not verified"
  for: [what, evidence-1, justification, notes]
- id: price-paid
  call: "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a"
  data: "0xa0712d680000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  value: 100000000000000000
  is: "0x"
  says: "a mint that pays 0.1 ETH goes through"
  for: [what, justification, notes]
- id: price-short
  call: "0x11c1f963bdc4dcf86ac009adcc3311df0be7684a"
  data: "0xa0712d680000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  value: 99999999999999999
  reverts_with: "Mint costs 0.1 eth per mint"
  says: "one wei less is refused"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-11c1f963, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: claims need one stored key''s signature (also the owner), set only
    by the initializer; only an owner upgrade replaces it. Claims are dormant today (token address has no code,
    nothing minted) but can restart. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim checks the eth_sign signer against slot 0x163, written only in the run initializer; signer() is the owner, sole upgrader; totalMinted 0 and tokens() has no code"
  claims: "9aed051ca15c079b1f3b1e7e36d7edad8b21305ed9aecda9b3de1fcc05a33dbf"
- who: "skylenet:T-01a2c0bf-6cb5-72d2-9813-d2c02a0ae703, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm signer=owner=plain EOA, claim checks ECDSA and refuses wrong signer, no setter, initializer ran, totalMinted 0, mint costs 0.1 ETH, owner gate refuses non-owner."
  claims: "e5f5b064dc74b25fdf4ff020eb74c20121447e5e3ba07b32c03de4632b03bd35"
related: []
---

## What happens

Buyers pay this sale 0.1 ETH first and get their token only on a claim signed by one stored key. If that key's account takes real code, claims fail and buyers can't make it vouch. Only an upgrade by the owner, the same account, replaces the key, so it must come first.

## Evidence

- The [implementation](https://etherscan.io/address/0xdd6cdad79d610132d6e1a138017651e127719f9d#code) checks each claim's ECDSA signer against the stored signer and reverts with "signature not verified".
- [signer()](https://etherscan.io/address/0x11c1f963bdc4dcf86ac009adcc3311df0be7684a#readProxyContract) is 0x1179…7600, which is also the owner, the only account that can upgrade the proxy.
- [tokens()](https://etherscan.io/address/0x11c1f963bdc4dcf86ac009adcc3311df0be7684a#readProxyContract) is 0x66d7…122f, an address with no code, and totalMinted() is 0.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy. Claim (selector 0x27324f32): passes a time guard (open since mintingStart), requires a buyer recorded at the index in a mapping (else 'Invalid mint index'), a Merkle proof against merkleRoot ('Proof not valid'), then hashes two uint256 values with the eth_sign prefix, recovers with OpenZeppelin ECDSA (precompile called with all gas) and compares with the signer in slot 0x163 ('signature not verified'). It then clears the index and calls safeTransferFrom(signer, buyer, id, 1) on the address in slot 0x165. Slot 0x163 is read by the getter, the claim (twice) and withdrawEth (caller == signer); it is written only in the initializer, which has run (slot 0 is 1). No setter: only upgradeTo/upgradeToAndCall, owner-only (owner 0x1179…7600, the same EOA as the signer, nonce 69). mint(uint256) is still open (0.1 ETH each, not paused, cap 6100) and writes the buyer mapping, but totalMinted is 0, so no index is recorded, and slot 0x165 (also only set by the initializer) holds an account with no code, so the transfer reverts. The claim is dormant; an owner upgrade, or a delegation at 0x66d7…122f, could revive it. Amended text: buyers need the key's signature and lose the release of what they bought when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated HIGH: buyers pay before the signed claim, and the live owner can upgrade. The owner is the signer, so the upgrade must come before its account moves: an account with code can't send a plain transaction (EIP-3607). Nobody has bought, and the token address can't deliver one today; neither decides the rating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the ECDSA recovery forwards all remaining gas to the precompile.
- Ruled out: an ERC-1271 path for a signer with real code: the final ERC-1271 selector is absent from the implementation.
- Ruled out: a setter for the signer: the slot is written only by the initializer, which has run; setSigner(address) is absent.
- Ruled out: path closed for good: the owner key is a live EOA that can upgrade, so the claim can be revived; the card states the dormancy instead.
- Ruled out: copies: the dossier lists none; the implementation 0xdd6c…f9d has its own row and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: buyers pay before the signed claim; the owner's upgrade is the update path (the census on #6059).
- 2026-12-28: the owner's nonce is now read (#6034).
- 2026-12-29: a signed claim was run (#6034).
