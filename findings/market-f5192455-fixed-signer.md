---
id: market-f5192455-fixed-signer
format: 2
title: OSYC market refuses all sales if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xf519245591794ac893a1ae4cfe817b9addb7ce1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1de97bbaceb3a9cd5e26df5fb4031b546567ddd2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the sale-signing key on an account without real code, or deploy a new market with another key before
  it moves.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  file: Market.sol
  lines:
  - 100
  - 101
  has: require(signatory == admin, "Invalid signatory");
  says: Buy recovers the signer with ecrecover and requires it to be the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: adminsrc
  source: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  file: Market.sol
  line: 39
  has: address admin = 0x44f7c870fA937578f6eacE3fCD4789726E105354;
  says: the admin key is set at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminslot
  storage: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  slot: '0x1'
  is: '0x00000000000000000000000044f7c870fa937578f6eace3fcd4789726e105354'
  says: the stored admin at the block is still the deployment key
  for:
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x44f7c870fa937578f6eace3fcd4789726e105354'
  is: empty
  says: the admin key's account has no code at the block, so it still signs
  for:
  - action
  - evidence-2
- id: burn
  source: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  file: Market.sol
  line: 115
  has: IERC20(osycAddress).burn(msg.sender, buyInfo.price);
  says: a sale burns the price in OSYC from the buyer
  for:
  - what
- id: transfer
  source: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  file: Market.sol
  lines:
  - 116
  - 123
  has: IERC721(buyInfo.collection).transferFrom(
  says: a sale moves the NFT from the seller to the buyer
  for:
  - what
- id: selbuy
  selector: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  fn: Buy((uint256,bool,address,uint16,uint16,uint16,uint256,address),uint8,bytes32,bytes32)
  says: Buy is in the runtime code
  for:
  - what
- id: selminted
  selector: '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  fn: mintedFromPid(uint256)
  says: the only other Market function is the mintedFromPid getter
  for:
  - what
- id: manager
  call: '0xddef9122b0b4d76df98e60fd97e36e8dc5831079'
  fn: managers(address)(bool)
  args:
  - '0xf519245591794ac893a1ae4cfe817b9addb7ce1e'
  is: 'true'
  says: the OSYC token lists this market as a manager at the block
  for:
  - notes
- id: "who-sends"
  source: "0xf519245591794ac893a1ae4cfe817b9addb7ce1e"
  file: "Market.sol"
  line: 73
  has: "require(tx.origin == msg.sender, \"Only EOA\");"
  says: "Buy acts for its sender: buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f5192455, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Market (OSYC): every Buy needs an ECDSA signature from admin, which only deployment sets; no function
    replaces it. Moved to fixed-signer (PQ-17, INFORMATIONAL): the old row''s rotatable key was the Ownable owner,
    which Buy never checks, so the only fix is a new market. Live at the block: OSYC lists this market as a manager,
    and the admin key has no code. The refuter agreed on every part, including the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buy requires ecrecover == admin (Market.sol:100-101); admin is fixed at line 39, slot 1 still holds it, and no function writes it (dispatcher: Buy, mintedFromPid, Ownable only)"
  claims: "1e690065e2cfac88dca4400e363707d12aa527655424c3a704c4c61c8b5930fe"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed sale only: the market burns the buyer's OSYC and moves the seller's NFT, holds nothing; admin key is set in the declaration and no function writes it; 10 checks ok."
  claims: "f50a6e0eac2540882b268304f1cb1e04292486fbf114ad3c910726bb48e6af49"
related: []
---

## What happens

This OSYC market sells NFTs for OSYC tokens, which it burns, and each sale needs an ECDSA signature from one key set at deployment. No function replaces that key. If its account takes real code, every sale is refused until a new market is deployed. Buyers cannot make it vouch.

## Evidence

- [Buy](https://etherscan.io/address/0xf519245591794ac893a1ae4cfe817b9addb7ce1e#code) recovers the sale signature with ecrecover and requires it to match the stored admin key.
- The [admin key](https://etherscan.io/address/0x44f7c870fA937578f6eacE3fCD4789726E105354) is set at deployment; the contract has no function that changes it.

## Reviewer notes

### Mechanism

Buy (Market.sol lines 67-131) requires tx.origin == msg.sender, builds an EIP-712 digest of the sale (buyer, pid, collection, token id, amounts, price, seller), recovers the signer with ecrecover (line 100) and requires it to equal the storage variable admin (line 101). admin is initialised at line 39 to 0x44f7c870fA937578f6eacE3fCD4789726E105354 and read at storage slot 1; no function writes it. The runtime code dispatches only Buy (0xb152bb24), mintedFromPid (0x4a44ce2c) and Ownable's owner, renounceOwnership and transferOwnership; onlyOwner guards nothing in Market, so the owner (0x1de97bbaceb3a9cd5e26df5fb4031b546567ddd2) cannot change admin. On a valid signature it burns the price in OSYC from the buyer (line 115) and moves the NFT from the seller with transferFrom or safeTransferFrom (lines 116-130). The admin key is an account without code with nonce 3 at the block. The OSYC token's managers(market) returns true at the block, so the path is not shown closed. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the admin: Buy has none (lines 97-101).
- Ruled out: a setter or upgrade for admin: not a proxy, and the dispatcher holds only Buy, mintedFromPid, owner, renounceOwnership and transferOwnership.
- Ruled out: a rated issue: ecrecover is called with all gas by Solidity's built-in, no fixed gas amount; the signature is checked in the same call that uses it.
- Ruled out: the row's old root issue (a rotatable key): the only replaceable address is the owner, which the signature check never uses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
