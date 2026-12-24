---
id: gone-9d4703d8-fixed-signer
format: 2
title: GONE mints stop if its fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9d4703d83bb21abad36551f18b0ff7ed99ef949c"
  name: "Gone"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d4703d83bb21abad36551f18b0ff7ed99ef949c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x69d7faa397764cdf4a29e38b43da9c5b8be64371"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the voucher signer free of real code (an EIP-7702 delegation works); a new signer needs a new contract.
evidence_level: source
checks:
- id: voucher
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: Gone.sol
  line: 134
  has: require(_recover(digest, sig) == voucherSigner, "no voucher");
  says: a free mint needs a voucher that recovers to voucherSigner
  for: [evidence-1, what, justification]
- id: recover
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: Gone.sol
  line: 124
  has: return ecrecover(digest, v, r, s);
  says: the voucher is recovered with ECDSA only
  for: [evidence-1, what]
- id: paidfirst
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: Gone.sol
  line: 142
  has: require(freeClaimedBy[msg.sender], "free mint first");
  says: the paid mint is open only to wallets that already made the free mint
  for: [what]
- id: immut
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: Gone.sol
  line: 19
  has: address public immutable voucherSigner;
  says: the voucher signer is immutable
  for: [justification, action, what]
- id: ctor
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: Gone.sol
  line: 35
  has: voucherSigner = signer_;
  says: the voucher signer is set in the constructor
  for: [justification]
- id: signer
  call: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  fn: voucherSigner()(address)
  is: '0x48e5a75a5ddb9fbf7dd279746afc97392882168f'
  says: the voucher signer at the block
  for: [action]
- id: signer-eoa
  code: '0x48e5a75a5ddb9fbf7dd279746afc97392882168f'
  is: empty
  says: the voucher signer has no code at the block
  for: [action, what]
- id: open
  call: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  fn: mintOpen()(bool)
  is: 'true'
  says: minting is open at the block
  for: [what]
- id: supply
  call: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  fn: totalSupply()(uint256)
  is: '85'
  says: 85 of 888 tokens exist, so the mint is not sold out
  for: [what]
- id: who-sends
  source: '0x9d4703d83bb21abad36551f18b0ff7ed99ef949c'
  file: 'Gone.sol'
  line: 132
  has: 'bytes32 inner = keccak256(abi.encodePacked(address(this), block.chainid, msg.sender, deadline));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFree (Gone.sol:134) requires the ecrecover result to equal immutable voucherSigner; mintPaid needs freeClaimedBy; the owner has no mint"
  claims: "fbdf8617c5c5a25744ccf651956cc997b4e3ba66d46a8406b65a44851b1141a0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "87b73eec9303e165532da9e153f49878d75eadbf03e4bd8f5f4d91b23bc29121"
related: []
---

## What happens

This NFT mints a wallet's first token only with a voucher signed by a signer fixed at deployment, and its paid second mint needs that first one. If the signer's account takes real code, nobody new can mint; existing tokens keep working. Minters can't make the key vouch.

## Evidence

- [mintFree](https://etherscan.io/address/0x9d4703d83bb21abad36551f18b0ff7ed99ef949c#code) requires the ecrecover result to equal the immutable voucherSigner.

## Reviewer notes

### Mechanism

mintFree (127-137) builds an eth-signed digest over this contract, the chain, the caller and a deadline, and requires _recover (115-125, ecrecover only) to equal voucherSigner, immutable and set in the constructor (19, 35). mintPaid (139-148) needs freeClaimedBy, which only mintFree sets, so it depends on the same voucher. There is no owner mint; the owner can only close the mint (setMintOpen) and set the base URI. Minting is open at the block, with 85 of 888 minted. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing, because mintPaid forwards each payment to the owner.
- Ruled out: an ERC-1271 path for a signer with code: _recover uses ecrecover only.
- Ruled out: a setter for the signer: voucherSigner is immutable.
- Ruled out: a gas amount fixed in code: ecrecover is called without a gas limit.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
