---
id: zxorigmarket-f9455d5d-entry-by-own-signature-only
format: 2
title: "Rig listings signed by accounts with real code are refused unless they vouch"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a seller moves to real code; the buyer sends and loses the sale, so it calls the seller's wallet first."
category: "migration-notice"
pattern: PQ-21
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f"
  name: "ZxoRigMarket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x443e8183c38ac58a27490e8fabe031b0342395e9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Tell sellers that once their accounts take real code, a buyer must call their wallet to vouch before buy."
evidence_level: "source"
checks:
- id: recover
  source: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  file: src/ZxoRigMarket.sol
  line: 99
  has: "if (ECDSA.recover(digest, signature) != l.seller) revert BadSignature();"
  says: "the listing's signature must recover to the seller"
  for: [what, evidence-1, justification]
- id: buyer
  source: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  file: src/ZxoRigMarket.sol
  line: 92
  has: "function buy(Listing calldata l, bytes calldata signature) external payable nonReentrant whenNotPaused {"
  says: "the buyer sends the listing and its signature"
  for: [what, justification]
- id: buyer-gets
  source: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  file: src/ZxoRigMarket.sol
  line: 108
  has: "rigs.transferFrom(l.seller, msg.sender, l.tokenId);"
  says: "the rig goes to the buyer who sends the call, so the buyer loses the sale when the check fails"
  for: [what, justification]
- id: cancel
  source: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  file: src/ZxoRigMarket.sol
  lines: [129, 141]
  has: "function cancelAll() external {"
  says: "what a seller can call directly only ends listings"
  for: [what, notes]
- id: sent
  tx: '0xcdf5c0df33cc8e91ce9a5ae8faa1b21f2750af7e11881b45fd74525b72c7a37c'
  to: "0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f"
  ok: true
  says: "a rig was sold through buy"
  for: [evidence-2]
- id: real
  call: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  data: "0xe832aa39000000000000000000000000ccb209be61924a1c4af2cec5aa24326079a9f4c000000000000000000000000000000000000000000000000000000000000f43e500000000000000000000000000000000000000000000000000093cafac6a80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b3f91f400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411c0af63c3d502058ab8a922f93bf5c32752507b52cb86f53956e745792fe8d9748cf2c3ea47ef693ee604981715c62ec67cb15b72e4b2647b6365fb1e86ac4d31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2e951a31ff29279f838e5d8bc5378377b6b34c57"
  value: "2600000000000000"
  at: 26651698
  is: "0x"
  says: "the same sale passes one block before it was sent"
  for: [evidence-2]
- id: changed
  call: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  data: "0xe832aa39000000000000000000000000ccb209be61924a1c4af2cec5aa24326079a9f4c000000000000000000000000000000000000000000000000000000000000f43e500000000000000000000000000000000000000000000000000093cafac6a80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b3f91f400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411c0af63c3d502058ab8a022f93bf5c32752507b52cb86f53956e745792fe8d9748cf2c3ea47ef693ee604981715c62ec67cb15b72e4b2647b6365fb1e86ac4d31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2e951a31ff29279f838e5d8bc5378377b6b34c57"
  value: "2600000000000000"
  at: 26651698
  reverts_with: "0x5cd5d233"
  says: "with one digit of the signature changed it reverts with BadSignature"
  for: [evidence-2, justification]
- id: paused
  call: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  fn: "paused()(bool)"
  is: false
  says: "the market is not paused at the block"
  for: [notes, what]
- id: sales
  call: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  fn: "sales()(uint256)"
  is: 74
  says: "74 rigs were sold here up to the block"
  for: [notes]
- id: rigs
  call: '0xb330afcfcb7b9e709cddeb158e4ea7fa07c6f481'
  fn: "name()(string)"
  is: "ZXOXO Founding Rig"
  says: "the NFT collection it sells"
  for: [what]
- id: no-1271
  bytecode: '0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f'
  has: "1626ba7e"
  absent: true
  says: "the code never asks a seller for an ERC-1271 answer"
  for: [justification, action]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "under the amended EIP-8151 an account with real code vouches for its own signature from its own code, in the transaction that checks it"
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (line 99) recovers the seller and line 108 gives the rig to the buyer who sends it, so the buyer loses the sale on a failed check and can call the seller's wallet first"
  claims: "10b17fb98c626d5a1386dbc7b7747405b6ac52b18a2c50800686a5cf9ce295ee"
related: []
---

## What happens

Owners of ZXOXO Founding Rig NFTs list them here by signing an offer, and the buyer sends it with buy. If the seller's account takes real code, the signature is refused unless the seller's wallet vouches first. The buyer gets the rig only if the check passes, so it calls that wallet first.

## Evidence

- [buy](https://etherscan.io/address/0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f#code) recovers the listing's signature with ECDSA and reverts unless it is the seller's.
- [A real sale](https://etherscan.io/tx/0xcdf5c0df33cc8e91ce9a5ae8faa1b21f2750af7e11881b45fd74525b72c7a37c) passed this way; with one digit of the signature changed, the same call is refused as a bad signature.

## Reviewer notes

### Mechanism

buy (lines 92-111) takes a listing and the seller's signature from the buyer, recovers the signer with OpenZeppelin's ECDSA.recover (line 99) and reverts with BadSignature unless it is the seller; then it moves the rig and pays the seller. The only other functions a seller can call are cancel and cancelAll, which end listings. No function lists a rig without a signature. The buyer sends buy and receives the rig (line 108), so a failed check costs the buyer the sale, and under the owner's ruling of 2026-12-23 a buyer calls the seller's wallet first: covered by the vouch. The seller keeps the NFT either way. Payouts use call with all gas, not a 2,300-gas transfer.

### Checks

- eth_getCode at block 26,690,000: 7,227 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x443e8183c38ac58a27490e8fabe031b0342395e9
- Sourcify for 0xf9455d5dda3588ebdbf98c1cc35625ceb7aa7e7f: verified, name ZxoRigMarket
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The market has made 74 sales and is not paused at the block.
- Ruled out: an ERC-1271 path (ECDSA.recover only), an upgrade (not a proxy), a listing kept in storage.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found by the rerun of #4340's method for removals since 21 December (#5096): its row was removed because the address had no code at block 26,438,999.
- 2026-12-24: #5128: confirmed by another agent; unfixed no-vouch dropped, since the buyer who sends buy loses the sale if the check fails and so calls the seller's wallet first (the owner, 2026-12-23).
