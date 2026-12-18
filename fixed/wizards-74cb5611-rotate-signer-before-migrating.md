---
id: wizards-74cb5611-rotate-signer-before-migrating
format: 2
title: Wizards allowlist signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The allowlist mint trusts one stored key the owner can replace; a key that moves to real code stops
  counting.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  name: Wizards
  code: verified
  code_url: https://etherscan.io/address/0x74cb5611e89078b2e5cb638a873cf7bddc588659#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9ae7806ad601bbdb5b547b426f9dc33ad7b01d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: If the presale is reopened, replace the allowlist key with setWhitelistAuthority before that key's account
  moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  file: Wizards.sol
  line: 3483
  has: address _signer = ECDSA.recover(messageDigest, signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  file: Wizards.sol
  line: 3484
  has: require(_signer == whitelistAuthority
  says: the recovered signer must be the stored allowlist key
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  file: Wizards.sol
  lines:
  - 3538
  - 3540
  has: whitelistAuthority = _address;
  says: the owner can replace the allowlist key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: owner()(address)
  is: '0xF9Ae7806aD601bBDb5B547B426f9dC33AD7B01D8'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - justification
- id: name
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: name()(string)
  is: Mystical Wizards
  says: the token name
  for:
  - what
- id: sale
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: saleIsActive()(bool)
  is: false
  says: the sale is switched off
  for:
  - what
- id: pub
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: publicSaleStart()(uint256)
  is: 1664082000
  says: the presale closed in September 2022
  for:
  - what
- id: supply
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: totalSupply()(uint256)
  is: 1234
  says: supply minted
  for:
  - what
- id: max
  call: '0x74cb5611e89078b2e5cb638a873cf7bddc588659'
  fn: maxSupply()(uint16)
  is: 1234
  says: supply cap reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74cb5611, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wizards allowlist signer must rotate its key before its account takes real code. A stored signer
    checked with ECDSA only that an owner or role admin can replace: PQ-17 INFORMATIONAL (a migration notice), was
    LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint's validateWhitelistSignature (Wizards.sol:3483-3484) needs ECDSA.recover == whitelistAuthority, owner-replaceable (3538); sale off, supply at cap, state stated."
  claims: "37575cbc58398f9d19363e651c9d0292f925577cdbe08a8f379cb93309a2ac9a"
related: []
---

## What happens

Wizards is an NFT whose presale mint needs a signature from the stored allowlist key, recovered with ECDSA. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The sale is off, the presale is over and supply is at its cap, so nothing mints now.

## Evidence

- [presale check](https://etherscan.io/address/0x74cb5611e89078b2e5cb638a873cf7bddc588659#code): the recovered signer must equal the stored allowlist key.
- [setWhitelistAuthority](https://etherscan.io/address/0x74cb5611e89078b2e5cb638a873cf7bddc588659#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

presaleMint calls validateWhitelistSignature (lines 3475-3486), which recovers the signer of a message over msg.sender with ECDSA.recover and requires it to equal whitelistAuthority. setWhitelistAuthority (3538) is onlyOwner. The owner is an EOA. Mint is closed at the block: saleIsActive false, publicSaleStart passed, supply equals maxSupply; the owner can reopen each (setSaleIsActive, setPublicSaleStart, setMaxSupply up to 3333).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the check has no path for signers with code (lines 3483-3484).
- Ruled out: direct path: mint() needs payment and an open public sale, not the key; it is closed too.
- Ruled out: holdings: ETH balance read at the block; no claim made about other assets.
- Ruled out: the allowlist key has never sent a transaction, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
