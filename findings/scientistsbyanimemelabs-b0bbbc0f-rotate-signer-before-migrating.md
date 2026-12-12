---
id: scientistsbyanimemelabs-b0bbbc0f-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint refuses its signer once that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  name: ScientistsByAnimemeLabs
  code: verified
  code_url: https://etherscan.io/address/0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x328424e95ec34cc062627508efe55ad01988adab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the allowlist signer with setAllowlistSigningAddress before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  file: '@rojiio/roji-smartcontracts-evm-core/contracts/utils/EIP712AccessControl.sol'
  lines:
  - 77
  - 78
  has: require(recoveredAddress == allowlistSignerAddress, "Invalid Signature");
  says: the mint signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintfn
  source: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  file: '@rojiio/roji-smartcontracts-evm-core/contracts/nfts/ROJIStandardERC721AWithMinterPaid.sol'
  line: 88
  has: function mint(uint256 quantity, bytes calldata signature) external payable requiresAllowlist(signature) whenNotPaused()
  says: the paid mint requires the allowlist signature and an unpaused contract
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  slot: 17
  is: '0x000000000000000000000000d262a7f3b8bb70ba511f977c86feada85d820945'
  says: the stored allowlist signer is 0xd262a7f3b8bb70ba511f977c86feada85d820945
  for:
  - what
- id: signercode
  code: '0xd262a7f3b8bb70ba511f977c86feada85d820945'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xd262a7f3b8bb70ba511f977c86feada85d820945'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: paused
  call: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: supply
  call: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  fn: availableSupply()(uint256)
  is: 0
  says: no supply is left for the signed mint
  for:
  - what
- id: unpause
  source: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  file: '@rojiio/roji-smartcontracts-evm-core/contracts/nfts/ROJIStandardERC721A.sol'
  line: 286
  has: function unpause() public onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can unpause
  for:
  - what
- id: setsupply
  source: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  file: '@rojiio/roji-smartcontracts-evm-core/contracts/nfts/ROJIStandardERC721AWithMinterPaid.sol'
  line: 109
  has: function setAvailableSupply(uint256 availableSupply_) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can set the available supply
  for:
  - what
- id: setter
  source: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  file: '@rojiio/roji-smartcontracts-evm-core/contracts/utils/EIP712AccessControl.sol'
  lines:
  - 57
  - 59
  has: allowlistSignerAddress = newSigningAddress;
  says: the admin role can replace the allowlist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x328424e95ec34cc062627508efe55ad01988adab'
  is: true
  says: 0x328424e95ec34cc062627508efe55ad01988adab holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x328424e95ec34cc062627508efe55ad01988adab'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x328424e95ec34cc062627508efe55ad01988adab'
  is: 529
  says: the admin account has sent 529 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0bbbc0f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: paid mint needs one stored allowlist signer; dormant (paused, no supply),
    live admin can reopen and setAllowlistSigningAddress; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT allowlist mint refuses its signer once that key's account takes real code: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card"
  claims: "93bf7714a4db09892ccef561e1335329a61b8178c91ef992b0ddd3948adbae28"
related: []
---

## What happens

This NFT's paid mint needs an allowlist signature that recovers, by ECDSA, to one stored signer key. The mint is paused and has no supply left; the admin can unpause it, add supply and replace the signer. If the signer's account takes real code, mints fail until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0xb0bbbc0f43d611351b3115bd5e338f4c402ae8c2#code) recovers the mint signature with ECDSA and requires it to equal the stored signer.
- setAllowlistSigningAddress replaces the signer; the [admin](https://etherscan.io/address/0x328424e95ec34cc062627508efe55ad01988adab) that may call it is an account without code.

## Reviewer notes

### Mechanism

mint(quantity, signature) runs the requiresAllowlist modifier (EIP712AccessControl lines 61-80): it requires allowlistSignerAddress to be set, builds the EIP-712 digest of Minter(msg.sender), recovers it with OpenZeppelin ECDSA and requires the result to equal allowlistSignerAddress (storage slot 17, 0xd262...0945 at the block). mint then requires not paused, quantity within per-address and per-request caps, payment of price per token and availableSupply >= quantity. At the block paused() is true and availableSupply() is 0, so the signed path is dormant; unpause, setAvailableSupply and setAllowlistSigningAddress all need DEFAULT_ADMIN_ROLE, which 0x3284...adab holds (an account with no code and 529 transactions), so the path can reopen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the modifier only compares the ECDSA result (lines 77-78).
- Ruled out: a closed path: paused and zero supply are both reversible by the live DEFAULT_ADMIN_ROLE holder.
- Ruled out: a signature checked later after others relied on it: the allowlist signature is checked in the same call that mints.
- Ruled out: a direct path for buyers: mintAdmin and mintDirect mint without a signature but only for role holders, not buyers.
- Ruled out: money at stake: the contract holds 0 ETH at the block and moves nothing through the signed path, so whose is left empty.
- Ruled out: a gas fault: no replays are listed, and the recovery is OpenZeppelin ECDSA forwarding all gas.
- Ruled out: the signer key has sent no transaction (nonce 0) and has no code; it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
