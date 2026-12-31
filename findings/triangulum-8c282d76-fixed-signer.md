---
id: triangulum-8c282d76-fixed-signer
format: 2
title: 'Triangulum mint signer is fixed: its account must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist or free mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  name: Triangulum
  code: verified
  code_url: https://etherscan.io/address/0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57196b8dfc2705e0fb49b9477a0a9ea5e2eb0c5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: ecdsa
  source: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  file: contracts/Triangulum.sol
  line: 160
  has: return ECDSA.recover(digest, signature) == _addresses.signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  file: contracts/Triangulum.sol
  lines:
  - 74
  - 76
  has: require(verify(signature, mintKey), "INVALID_SIGNATURE");
  says: mints of any type other than public must pass verify
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  file: contracts/Triangulum.sol
  line: 56
  has: _addresses = addresses;
  says: the constructor stores the signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfg
  source: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  file: contracts/Triangulum.sol
  lines:
  - 130
  - 134
  has: _config = config;
  says: setSaleConfig writes the sale settings, not the addresses struct
  for:
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  slot: '0x12'
  is: '0x00000000000000000000000036904611ffac41c1a9f3209b7de539d94472c849'
  says: the stored signer is 0x3690...c849
  for:
  - what
- id: sale
  call: '0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8'
  fn: saleStatus()(uint8)
  is: '1'
  says: the sale status is OPEN (1)
  for:
  - what
- id: "who-sends"
  source: "0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8"
  file: "contracts/Triangulum.sol"
  line: 70
  has: "function mintNFTs(bytes calldata signature, MintKey calldata mintKey) external payable saleIsOpen doesNotExceedMaxSupply(mintKey.quantity) {"
  says: "mintNFTs has no sender check: the signature can be brought by a different account"
  for:
  - what
  - justification
  - notes
- id: signer-code
  code: '0x36904611ffac41c1a9f3209b7de539d94472c849'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - what
  - justification
  - notes
- id: signer-nonce
  nonce: '0x36904611ffac41c1a9f3209b7de539d94472c849'
  is: '0'
  says: 'the signer account has sent no transaction'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8c282d76, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, though the mechanism is clear: the signer cannot be rotated, so the card
    should say keep the signer a plain key or deploy anew; owner can only lower the public price; dormancy: the
    signer''s last recovery seen is block 16,808,161 (131 recoveries, none since up to 24.7M) and the only call
    in 90 days is an approval, not a mint; the card says the sale is open but not that signed mints look dormant,
    which patterns.md requires for a restartable contract (gap 24.7M to 26.3M unchecke'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''Triangulum mint signer is fixed: its account must not take real code''. Triangulum''s allowlist
    and free mints need an ECDSA signature from one signer address. The constructor sets that address and no function
    replaces it. If the signer''s account takes real code, those mints fail; an EIP-7702 delegation keeps working.
    Public mints need no signature. The sale is open. INFORMATIONAL PQ-17 (confirmed), moved from the old entry.
    Refuter disagree, objections kept as the reader''s notes, none a failing part: action: left empty, though the
    mechanism is clear: the signer cannot be rotated, so the card should say keep the signer a plain key or deploy
    anew; owner can only lower the public price; dormancy: the signer''s last recovery seen is block 16,808,161
    (131 recoveries, none since up to 24.7M) and the only call in 90 days is an approval, not a mint; the card says
    the sale is open but not that signed mints look dormant, which patterns.md requires for a restartable contract
    (gap 24.7M to 26.3M unchecked).'
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Triangulum.sol:56 sets the _addresses signer; verify recovers it (line 160) for allowlist/free mints; saleStatus 1, public mints unsigned; signer has no code and nonce 0; no setter"
  claims: "5e56f409f7d65e550657dab616a9ec5e87fec8291317e00f52faf8ac2d7ae946"
related: []
---

## What happens

Triangulum's allowlist and free mints need an ECDSA signature from one signer address. The constructor sets that address and no function replaces it. If the signer's account takes real code, those mints fail. Allowlisted buyers cannot make it vouch. Public mints need no signature. The sale is open.

## Evidence

- [verify](https://etherscan.io/address/0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8#code) accepts a mint only if ECDSA recovery equals the stored signer.
- [setSaleConfig](https://etherscan.io/address/0x8c282d7654864da8cf43ff0f48e5608f1ddc14f8#code) rewrites the sale settings, not the signer; only the constructor sets it.

## Reviewer notes

### Mechanism

mintNFTs (Triangulum.sol 70-85) calls verify for sale types ALLOWLIST and FARMOORE; PUBLIC skips it. verify (148-161) returns ECDSA.recover(digest, signature) == _addresses.signer, with no ERC-1271 branch. _addresses is assigned only in the constructor (line 56); setSaleConfig (130-134) writes _config only. The contract is not a proxy and is not upgradeable, so the signer changes only with a new deployment. The signer sits in slot 18 and is a plain account with nonce 0 at the block. Amended text: allowlisted buyers need the key's signature and lose the allowlist or free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 148-161).
- Ruled out: a function that replaces the signer: setSaleConfig writes only _config (lines 130-134); the rest of the file never writes _addresses.
- Ruled out: a signature-free path: public mints need none (lines 74-76), so the sale as a whole keeps running; only the allowlist (0.02 ETH) and free (0) mints depend on the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: the action is filled in; who holds the key does not change it.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
