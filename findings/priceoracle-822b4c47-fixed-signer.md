---
id: priceoracle-822b4c47-fixed-signer
format: 2
title: "NFTs in Forward's vaults stay locked if this oracle's one signer takes real code"
status: confirmed
severity: HIGH
justification: "Vault owners couldn't withdraw their NFTs: each withdrawal needs a signed price, unless Forward's owner switches."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x822b4c4713433c6b88547845850a39343bf0957e'
  name: PriceOracle
  code: verified
  code_url: https://etherscan.io/address/0x822b4c4713433c6b88547845850a39343bf0957e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Have Forward's owner name another price oracle before the signing account moves to real code."
evidence_level: source
checks:
- id: reader
  call: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  fn: "priceOracle()(address)"
  is: "0x822b4c4713433c6b88547845850a39343bf0957e"
  says: "Forward reads its prices from this oracle"
  for: [what, justification, notes]
- id: vault-price
  source: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  file: "src/Vault.sol"
  line: 139
  has: 'uint256 price = protocol.priceOracle().getPrice('
  says: "withdrawing an NFT from a vault asks this oracle for a price first"
  for: [what, justification, notes]
- id: no-skip
  call: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  fn: "withdrawValidator()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no validator is set, so no withdrawal skips the price"
  for: [what, justification, notes]
- id: switch
  source: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  file: "src/Forward.sol"
  line: 225
  has: 'function updatePriceOracle(address newPriceOracle) external onlyOwner {'
  says: "Forward's owner can name another oracle"
  for: [justification, action, notes]
- id: forward-owner
  call: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  fn: "owner()(address)"
  is: "0xf3d63166f0ca56c3c1a3508fce03ff0cf3fb691e"
  says: "Forward's owner at the block"
  for: [justification, action, notes]
- id: forward-owner-live
  nonce: "0xf3d63166f0ca56c3c1a3508fce03ff0cf3fb691e"
  min: 683
  says: "the owner has sent transactions"
  for: [justification, notes]
- id: getprice
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: src/PriceOracle.sol
  lines:
  - 42
  - 45
  has: if (!_verifyMessage(id, maxAge, message)) {
  says: getPrice reverts unless the message verifies
  for:
  - what
- id: recover
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: lib/oracle/contracts/ReservoirOracle.sol
  lines:
  - 80
  - 103
  has: return signerAddress == RESERVOIR_ORACLE_ADDRESS;
  says: the recovered signer must equal the fixed oracle address
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: lib/oracle/contracts/ReservoirOracle.sol
  line: 23
  has: address immutable RESERVOIR_ORACLE_ADDRESS;
  says: the signer address is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: src/PriceOracle.sol
  line: 12
  has: constructor(address reservoirSigner) ReservoirOracle(reservoirSigner) {}
  says: the signer is set only at deployment
  for:
  - action
- id: signer
  bytecode: '0x822b4c4713433c6b88547845850a39343bf0957e'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd904492726
  says: the deployed code embeds the signer 0x32da57e7…2726
  for:
  - justification
  - what
- id: delegation
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: "who-sends"
  source: "0x822b4c4713433c6b88547845850a39343bf0957e"
  file: "src/PriceOracle.sol"
  line: 16
  has: "function getPrice("
  says: "any account can ask for a price and brings the signed message"
  for:
  - what
  - justification
  - notes
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: forward-owner-key
  code: "0xf3d63166f0ca56c3c1a3508fce03ff0cf3fb691e"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  at: 26726400
  says: "the owner is an account held by a key, with an EIP-7702 delegation"
  for: [justification, action, notes]
- id: switch-run
  call: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  fn: "updatePriceOracle(address)()"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0xf3d63166f0ca56c3c1a3508fce03ff0cf3fb691e"
  is: []
  at: 26726400
  says: "a call from the owner names another oracle"
  for: [justification, action, notes]
- id: switch-other
  call: "0x856523801f13fb8ca62e597ac8b738d40d0df38e"
  fn: "updatePriceOracle(address)"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-822b4c47, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PriceOracle (verified): getPrice accepts only messages signed by RESERVOIR_ORACLE_ADDRESS, immutable
    from deployment, no setter, no proxy, recovery with all gas; the signer holds an EIP-7702 delegation today,
    which still recovers. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds nothing, no known caller. The refuter
    agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyMessage (ReservoirOracle.sol:103) accepts only the immutable signer set in the constructor; no setter, no proxy, no ERC-1271; node shows the signer is a 7702 delegation"
  claims: "f02d248492dcb35293631ec810e3b9b0db0f31d221d34e1978cf1a2ac054e8cf"
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,438,999: the immutable signer is a 7702 delegation, Forward's vaults ask this oracle for a price, and Forward's owner can switch it."
  claims: "0347824e334247cf5a1edbef33b5518dffd8b24efb1cf950e912c4d3da0c7e2c"
related: []
---

## What happens

Forward keeps users' NFTs in vaults, and a withdrawal needs a price from this oracle. The oracle takes a price only when one signer, fixed at deployment, signed it. If that signer's account takes real code, every price is refused and the NFTs stay in until Forward's owner names another oracle.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x822b4c4713433c6b88547845850a39343bf0957e#code) recovers the signature and accepts it only from the immutable oracle address.

## Reviewer notes

### Mechanism

getPrice (PriceOracle.sol 16-59) decodes the message and calls _verifyMessage (ReservoirOracle.sol 33-104), which recovers the signer with ecrecover and returns true only if it equals RESERVOIR_ORACLE_ADDRESS, an immutable set in the constructor (line 23, 27-29). The deployed code embeds 0x32da57e736e05f75aa4fae2e9be60fd904492726. No setter exists; the contract is not a proxy. The recovery is a STATICCALL with all remaining gas (GAS STATICCALL), so no fixed gas amount. Amended text: readers of the oracle need the key's signature and lose the price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Readers (check `readers`): Forward 0x85652380 stores this oracle, and two contracts, 0x2c4a657c and 0x070df28e, have called it. In a Forward vault, withdrawERC721s (Vault.sol 114-185) asks for a price unless a validator lets the owner skip royalties, and none is set. Forward's owner can switch by updatePriceOracle (225): rated by its reader, HIGH (the census on #6070).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call forwards all gas (opcodes GAS, STATICCALL in the runtime code).
- Ruled out: a way to replace the signer: the address is immutable and no function sets it (PriceOracle.sol 9-60).
- Ruled out: the signer already having real code: at the block it holds an EIP-7702 delegation, which EIP-8151 still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to HIGH: rated by its reader, Forward, whose vaults need a price before a withdrawal (skylenet's reading on #6089, the census's rule on #6070).
- 2026-12-28: the search for its readers is now cited (#6135).
- 2026-12-28: Forward's owner is a key-held account, 0xf3d63166; the switch was run from it.
- 2027-01-01: #6089: confirmed by a second reader (not the finder): every fact and check re-read at the block; HIGH stands.
