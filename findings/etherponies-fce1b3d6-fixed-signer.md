---
id: etherponies-fce1b3d6-fixed-signer
format: 2
title: EtherPonies claims stop for good if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  name: EtherPonies
  code: bytecode
  code_url: https://etherscan.io/address/0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xffa0efe3ce8f319ae58e232f28b80dfb06c3b494'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the signer''s account free of real code, or mint pending claims with ownerMint first: the stored signer
  cannot be replaced.'
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  has: 601060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161492
  says: the recovered address is compared (EQ) with the address in storage slot 16
  for:
  - evidence-1
  - justification
  - what
- id: slot16
  storage: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  slot: '0x10'
  is: '0x000000000000000000000000ffa0efe3ce8f319ae58e232f28b80dfb06c3b494'
  says: the stored signer is 0xffa0efe3ce8f319ae58e232f28b80dfb06c3b494
  for:
  - evidence-1
  - what
- id: nowrite
  bytecode: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  has: 601060006101000a
  absent: true
  says: no code writes slot 16 the way transferOwnership writes the owner's slot 10
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownerwrite
  bytecode: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  has: 600a60006101000a
  says: the write pattern of the owner's slot 10, which has no slot-16 counterpart
  for:
  - notes
- id: owner
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: owner()(address)
  is: '0xffa0efe3ce8f319ae58e232f28b80dfb06c3b494'
  says: the owner is the same account as the signer
  for:
  - action
- id: ownercode
  code: '0xffa0efe3ce8f319ae58e232f28b80dfb06c3b494'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: tx
  tx: '0x920c5da6c422c4600139c7e946ced48722f887cebe311581ffb1db2137d93e34'
  to: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  ok: true
  says: a claimTokenForAddress call for token 999 succeeded in block 13,560,678
  for:
  - evidence-2
  - what
- id: sigok
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  data: '0xbec733eb00000000000000000000000000000000000000000000000000000000000003e70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004132ba19902c6008ecd676531bd4374f1dbb51341d6406cf6f522d046bb30c60bd395e3ff4c57bf15d840953bb648bbedd9387ee18ba24bd9b38b830e15ab099921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x256dfa6dd3b3c617f1ae0b80cb48f370729b28b8'
  reverts_with: 'ERC721: token already minted'
  says: replayed at the block, that claim's signature still passes and only the mint of the existing token 999 fails
  for:
  - evidence-2
  - what
- id: sigbound
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  data: '0xbec733eb00000000000000000000000000000000000000000000000000000000000003e70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004132ba19902c6008ecd676531bd4374f1dbb51341d6406cf6f522d046bb30c60bd395e3ff4c57bf15d840953bb648bbedd9387ee18ba24bd9b38b830e15ab099921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same signature from another caller fails before the mint check, so it is bound to its claimer
  for:
  - evidence-2
- id: ownermint
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  from: '0xffa0efe3ce8f319ae58e232f28b80dfb06c3b494'
  is: ''
  says: the owner can mint an unminted token to any address without a signature
  data: '0xd52c57e000000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
  - what
- id: notowner
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: ownerMint(uint256,address)()
  args:
  - 2000
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: ownerMint is for the owner only
  for:
  - action
  - what
- id: withdraw
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: withdraw()()
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw the ETH the contract holds, its sale proceeds
  for:
  - whose
- id: maxsupply
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: getMaxSupply()(uint256)
  is: 7777
  says: claims are open up to token 7,777
  for:
  - notes
- id: supply
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: totalSupply()(uint256)
  is: 15
  says: 15 tokens exist
  for:
  - notes
- id: setter
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  data: '0xce66922f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can change the max supply and the sale settings
  for:
  - notes
- id: no1271
  selector: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - notes
- id: no1271old
  selector: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call in the code
  for:
  - notes
- id: allgas
  bytecode: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  has: 6020604051602081039080840390855afa
  says: the call to the recovery precompile forwards all gas
  for:
  - notes
- id: name
  call: '0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3'
  fn: name()(string)
  is: EtherPonies
  says: the contract's name on chain
  for:
  - name
- id: "who-sends"
  tx: "0xceee9667c9d975334019cd4d4539f85d277c3223daa863bf2195d958be685c33"
  to: "0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3"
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
- who: r-fce1b3d6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EtherPonies (unverified, bytecode): free signed claims and a second signed mint check the signer
    in slot 0x10, which no code writes (28 SSTOREs, none to it; no delegatecall or selfdestruct): moved to fixed-signer.
    Open (cap only, a 2021 signature still passes); signer and owner are the same live EOA, who can mint directly
    with ownerMint. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EtherPonies (unverified, bytecode): free signed claims and a second signed mint check the signer in slot 0x10, which no code writes (28 SSTOREs, none to it; no delegatecall or selfdestruct): moved ..."
  claims: "3d192290e5562623b000adcaefd9e9eaa6096a2fbd201f3cc408e3c1c6a5bce1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the free mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "01e8a86bf20dcce9dc1343d6314147270ef21ec443550a2e7dc44af38f50af28"
related: []
---

## What happens

EtherPonies lets a buyer mint a chosen token for free with a signature from a signer address stored at deployment. No function can replace it. If that account takes real code, claims stop; the owner can still mint directly. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xfce1b3d6a56e43e4c6331f8a70627dd44e7250e3#code) compares the recovered signer with a stored address that no function writes again.
- [A claim of token 999](https://etherscan.io/tx/0x920c5da6c422c4600139c7e946ced48722f887cebe311581ffb1db2137d93e34) passed the signature check in November 2021.

## Reviewer notes

### Mechanism

Unverified code. claimTokenForAddress (0xbec733eb) and claimTokenNoAddress (0xe8781cc6) hash the token number (one variant with the caller), make it an eth_sign message, recover it with ecrecover (a STATICCALL that forwards all gas) and require the result to equal the address in storage slot 16 (read at 0x33e2; getter _owner(), 0xb2bdfa7b). On a match they mint that token to the caller, with no payment, if it is unminted and between 1 and getMaxSupply (7,777 at the block). Slot 16 holds 0xffa0...b494, an account with no code at the block, which is also the Ownable owner in slot 10. The runtime code reads slot 16 in two places and never writes it; the Ownable owner (slot 10) is written by transferOwnership and renounceOwnership, which leave slot 16 alone. There is no proxy and no delegatecall, so only a new deployment changes the signer. The path is open at the block: no pause flag guards it, 15 tokens exist, and only the owner can lower getMaxSupply through 0xce66922f (setter of price, max supply, purchase indexes and base URI). The owner can mint any unminted token to any address with ownerMint(uint256,address), without a signature. The contract had no calls in the 90 days to the block; the last recoveries seen were in November 2021. Amended text: claimants send the key's signature and lose the free mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile passes GAS (bytes 855afa), so nothing breaks with nobody migrating.
- Ruled out: a setter for the signer: the slot-10 write pattern of transferOwnership (600a60006101000a) exists, the same pattern for slot 16 does not.
- Ruled out: a voucher others relied on: a claim is free, and the owner can mint any unminted token to anyone with ownerMint, so unused claim signatures can already be voided without migrating.
- Ruled out: withdraw sends the balance to the owner with a 2,300-gas transfer; it is owner-only and has nothing to do with the signature check, so it is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
