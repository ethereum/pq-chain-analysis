---
id: archem-59d2f311-fixed-signer
format: 2
title: Archem whitelist mint stops for good if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the free mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  name: Archem
  code: verified
  code_url: https://etherscan.io/address/0x59d2f3119d0eb74350acdb3ae9c03654f422555f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac066324eec5a2d867ae33c98c9ea7e88cc493c2'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while whitelist mints are wanted, or close that sale first with
  setMintStartTime(0).
evidence_level: source
checks:
- id: recover
  source: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  file: Archem.sol
  lines:
  - 1864
  - 1869
  has: require(signerAddress == keccak256(
  says: WhitelistMint requires the ECDSA-recovered signer of msg.sender's hash to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  file: Archem.sol
  line: 1840
  has: signerAddress = signerAddress_;
  says: the signer is written in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  slot: 15
  is: '0x000000000000000000000000ac066324eec5a2d867ae33c98c9ea7e88cc493c2'
  says: the stored signer is 0xac06...93c2
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  fn: owner()(address)
  is: '0xac066324eec5a2d867ae33c98c9ea7e88cc493c2'
  says: the owner is the same address as the signer
  for:
  - action
  - what
  - whose
- id: signer-code
  code: '0xac066324eec5a2d867ae33c98c9ea7e88cc493c2'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: public
  source: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  file: Archem.sol
  lines:
  - 1852
  - 1855
  has: require(msg.value >= Price * quantity
  says: PublicMint mints for a price without a signature once its start time is set
  for:
  - what
- id: set-start
  source: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  file: Archem.sol
  lines:
  - 1896
  - 1897
  has: function setMintStartTime(uint32 timestamp) external onlyOwner
  says: the owner sets the whitelist start time; 0 closes it
  for:
  - action
- id: window
  call: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  fn: saleConfig()(uint32,uint32,uint256)
  is:
  - '1666225372'
  - '1666225372'
  - '10'
  says: both sales opened on 2022-10-20 and are not closed
  for:
  - action
  - what
- id: supply
  call: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  fn: totalSupply()(uint256)
  is: '473'
  says: 473 tokens minted
  for:
  - action
- id: size
  bytecode: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  has: 7f0000000000000000000000000000000000000000000000000000000000000682
  says: the collection size immutable is 1,666, so the sale is not sold out
  for:
  - action
- id: withdraw
  source: '0x59d2f3119d0eb74350acdb3ae9c03654f422555f'
  file: Archem.sol
  lines:
  - 1906
  - 1908
  has: function withdraw() external onlyOwner
  says: the owner withdraws the sale proceeds the contract holds
  for:
  - whose
- id: "who-sends"
  source: "0x59d2f3119d0eb74350acdb3ae9c03654f422555f"
  file: "Archem.sol"
  line: 1862
  has: "function WhitelistMint(uint256 quantity, bytes calldata signature) external payable callerIsUser {"
  says: "WhitelistMint acts for its sender: the user sends it with the signature"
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
- who: r46-59d2f311, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Archem: whitelist mint needs a signature from a signer set only in the constructor (the owner''s
    account); nothing replaces it and no owner call mints for whitelisted users. Moved to fixed-signer, PQ-17, INFORMATIONAL.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerAddress set only in the constructor (line 1840); no setter; slot 15 equals owner(); public mint takes no signature"
  claims: "5a607a07fb3587618e81a5e660231f92dfa39c513fa460a4afba51ba822004d9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers hold the key's signature and lose the free mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3dc3e55d0cf51a952e871499bbc002e3309179ad600b6c6b306e6755f1ddbde9"
related: []
---

## What happens

Archem's free whitelist mint needs an ECDSA signature from one signer, set at deployment: the owner's account. No function replaces it. If that account takes real code, the whitelist mint refuses everyone. Whitelisted buyers cannot make it vouch. The paid public mint stays open.

## Evidence

- [WhitelistMint](https://etherscan.io/address/0x59d2f3119d0eb74350acdb3ae9c03654f422555f#code) requires the recovered address to equal the stored signer, written only in the constructor.

## Reviewer notes

### Mechanism

WhitelistMint (Archem.sol, lines 1862-1875) hashes msg.sender as an eth_sign message, recovers the signature with OpenZeppelin ECDSA (ecrecover, line 1748) and requires it to equal signerAddress (lines 1864-1869); it takes no payment. signerAddress (line 1822, storage slot 15) is written only in the constructor (line 1840); the contract has no setter and no upgrade path. At block 26,438,999 slot 15 holds 0xac06...93c2, the same address owner() returns; it has no code and nonce 7. The whitelist and public sale start times are both 1666225372 (2022-10-20), both open; the owner can change them with setMintStartTime and setPublicMintStartTime. totalSupply is 473 against a collection size of 1,666 (the immutable 0x682 in the runtime code), so the signed path can still succeed. PublicMint (lines 1852-1860) mints without a signature at 0.01 ETH per token. The 0.01 ETH held goes to the owner through withdraw. Amended text: whitelisted buyers send the key's signature and lose the free mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: signerAddress is assigned only at line 1840 (constructor); no other function writes it, so this is a fixed signer, not a key to rotate.
- Ruled out: an ERC-1271 or code-size path for a signer with code: WhitelistMint has none (lines 1862-1869).
- Ruled out: sold out: totalSupply 473 is below the collection size 1,666.
- Ruled out: a key-only direct call by the signer doing the same act: no owner mint function exists; the paid PublicMint is the only other way to mint, open to anyone.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
