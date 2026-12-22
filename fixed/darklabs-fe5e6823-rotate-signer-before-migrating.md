---
id: darklabs-fe5e6823-rotate-signer-before-migrating
format: 2
title: Dark Labs Crossmint minting stops if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the key holder moves that account to real code, and a delegate can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  name: DarkLabs
  project: darklabs
  code: verified
  code_url: https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfaa0c53401fdaae464d8bab1b6aa4d8e1f5e23c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Have a delegate replace the stored signing key with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/Common/Signed.sol
  line: 25
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/Common/Signed.sol
  lines:
  - 28
  - 30
  has: return extracted == _signer;
  says: the recovered address is accepted only when it equals the stored key
  for:
  - evidence-1
  - what
- id: crossmint
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/DarkLabs/DarkLabs.sol
  lines:
  - 109
  - 115
  has: if(!_verifySignature(abi.encodePacked(recipient), signature))
  says: the Crossmint mint is the function that verifies the signature over the recipient
  for:
  - what
- id: rotate
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/DarkLabs/DarkLabs.sol
  lines:
  - 166
  - 167
  has: function setSigner(address signer) external onlyDelegates{
  says: a delegate can replace the stored key with setSigner
  for:
  - action
  - justification
  - what
- id: delegate-gate
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/Common/Delegated.sol
  lines:
  - 10
  - 12
  has: require(_delegates[msg.sender], "Invalid delegate" );
  says: setSigner and setConfig are open to delegates only
  for:
  - action
  - justification
  - what
- id: setdelegate
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/Common/Delegated.sol
  lines:
  - 25
  - 26
  has: function setDelegate(address addr, bool isDelegate_) public onlyOwner {
  says: the owner sets and removes delegates
  for:
  - notes
- id: delegates
  call: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: isDelegate(address)(bool)
  args:
  - '0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0'
  from: '0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0'
  is: true
  says: the owner is a delegate, so the key and the sale state can be replaced
  for:
  - action
  - what
- id: owner
  call: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: owner()(address)
  is: '0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0'
  says: the owner that sets delegates
  for:
  - notes
- id: state
  call: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: config()(uint64,uint16,uint8)
  is:
  - 1000000000000000000
  - 875
  - 0
  says: the whitelist sale is state NONE (closed) at the block, with max supply 875
  for:
  - what
- id: salecheck
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/DarkLabs/DarkLabs.sol
  lines:
  - 179
  - 182
  has: if(cfg.saleState != SaleState.WHITELIST)
  says: both mint paths revert while the sale state is not WHITELIST
  for:
  - what
- id: reopen
  source: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  file: contracts/DarkLabs/DarkLabs.sol
  lines:
  - 154
  - 159
  has: if(uint8(newConfig.saleState) > 1) revert InvalidSaleState();
  says: setConfig accepts the WHITELIST state and writes the new config
  for:
  - what
- id: supply
  call: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: totalSupply()(uint256)
  is: 333
  says: 333 tokens are minted, under the 875 cap, so the sale can be reopened
  for:
  - what
- id: storedkey
  storage: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  slot: 11
  is: '0x243eed63b365f896b21ba837ad3fbdb2c2ef518f'
  says: the trusted signing key held in storage
  for:
  - evidence-2
  - what
- id: signer
  code: '0x243eed63b365f896b21ba837ad3fbdb2c2ef518f'
  is: empty
  says: the key holder's account is an EOA today; the notice is for when it takes real code
  for:
  - notes
- id: no1271
  selector: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 fallback for a signer with code
  for:
  - what
- id: tx
  tx: '0x7120953f8e9841f909e09e9fce91b1d8290ecac978d1358fd740b24d697e2495'
  to: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  ok: true
  says: the January 2023 signed mint to this contract succeeded
  for:
  - evidence-2
- id: namecall
  call: '0xfe5e68233fd6de2e405dde432c116f4e41edf72d'
  fn: name()(string)
  is: Dark Labs
  says: the collection's name on chain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe5e6823, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice. The signed Crossmint mint requires ecrecover
    to match the one allowlist signer key in storage (an EOA at the block, nonce-checked), so if that account takes
    real code the signed mint reverts until a delegate calls setSigner; sale state is NONE but 333/875 minted, so
    delegates can reopen the sale, and ERC-1271 offers no second path (selector absent in both byte orders). Both
    readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: crossMint compares ecrecover with the stored slot-11 key, setSigner is delegate-only and the owner is a live delegate (no code, nonce 192); the closed sale is reopenable (333/875)."
  claims: "06f8a6559a7ce440ae67d32d189c2c1f20138dc38476447523dd0a54788b2108"
related: []
---

## What happens

This NFT contract mints allowlisted buyers through a Crossmint call that carries a signature from one stored key. The whitelist sale is closed at this block; delegates can reopen it. If the key holder's account takes real code, the signature stops recovering until a delegate installs a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code) recovers each signature and accepts it only when it matches the stored key.
- A [Crossmint mint in January 2023](https://etherscan.io/tx/0x7120953f8e9841f909e09e9fce91b1d8290ecac978d1358fd740b24d697e2495) succeeded with a signature recovering to the key still stored there.

## Reviewer notes

### Mechanism

crossMint (DarkLabs.sol, lines 109-115) is the one function that verifies a signature: it calls _verifySignature(abi.encodePacked(recipient), signature), which hashes (address(this), msg.sender, recipient), recovers the signature with ECDSA (Signed.sol, line 25) and accepts it only when it equals the stored _signer (Signed.sol, lines 28-30). The key sits in storage slot 11; setSigner (DarkLabs.sol, lines 166-167), open to delegates only, replaces it. Delegates are set by the owner (Delegated.sol, lines 25-26), and each owner is made one on transferOwnership; the owner at the block is 0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0, an EOA that is itself a delegate. The whitelist sale is state NONE at the block (config returns price 1e18, max supply 875, state 0) and total supply is 333 under the 875 cap, so a delegate can reopen the sale with setConfig, and the signed path with it; both mint paths gate on that state. The direct mint (line 91) uses a Merkle proof against the stored root, with no signature; mintTo (line 134) needs none either. The recovery is OpenZeppelin's ECDSA.recover, which forwards all its gas to the precompile. In the January 2023 transaction 0x7120953f (crossMint(uint16,address,bytes), from the Crossmint operator EOA 0xdAb1a…, 1 ETH) the 65-byte calldata signature recovers to 0x243eed63b365f896b21ba837ad3fbdb2c2ef518f, the address storage holds today, re-derived off chain from the calldata and matching the study's trace record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for a signer with code: no isValidSignature selector in the runtime code, checked in both byte orders.
- Ruled out: a fixed gas amount on the recovery: the recovery is OpenZeppelin's ECDSA.recover, which forwards all its gas to the precompile; the study's scan found no gas constant for this code.
- Ruled out: the sale closed for good: total supply 333 is under the 875 cap and setConfig accepts the WHITELIST state, so a delegate can reopen the sale and the signed path with it.
- Ruled out: another signed path: every function of the verified source was read; the direct whitelist mint uses a Merkle proof, the delegate-only mintTo takes no signature, and no other function calls the signer helpers.
- Ruled out: an empty signer slot or an already-migrated key: storage slot 11 holds 0x243eed63b365f896b21ba837ad3fbdb2c2ef518f and that account holds no code at the block.
- Ruled out: a replay: the study's tables list no replay for this code family, and the only signed call on record is the January 2023 mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
