---
id: perlaverde-28d1ebc0-signed-shortcut-lost
format: 2
title: PerlaVerde holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  name: PerlaVerde
  code: verified
  code_url: https://etherscan.io/address/0x897a91c6eea2019fa37934917ddb1c99c9771e17#code
  proxy_of: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  copies: 2
  family: 218197bd8f1aec6397c4cbe7ceeb8196
  upgradeable: 'yes'
  admin: '0xf7f8cd8638119d51f963f08f6015d83d39c87768'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000897a91c6eea2019fa37934917ddb1c99c9771e17'
  says: the EIP-1967 implementation slot holds the PerlaVerde token code
  for:
  - evidence-3
  - what
- id: proxy-delegate
  source: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  file: node_modules/@openzeppelin/contracts/proxy/Proxy.sol
  lines:
  - 58
  - 60
  has: _delegate(_implementation());
  says: the proxy's fallback delegates calls to the implementation
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  fn: approve(address,uint256)
  says: the deployed implementation code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: function permit(
  says: permit is the token's signed approval taking the holder's v, r, s
  for:
  - evidence-1
  - what
- id: recover
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check
  for:
  - what
- id: approve-body
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reads the signer from the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature and reverts
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x897a91c6eea2019fa37934917ddb1c99c9771e17'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-works
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '2000000000'
  - 27
  - '0xdd2da87bdf894ecb5217448c51d658a01301dd4885dfe7c41d1cf8189b6745e3'
  - '0x7e43addd179bbdfc61fb9373efc20a45986b135aab4a7823a15b06700a599be7'
  is: null
  says: 'a permit call with a fresh valid signature succeeds at the block: the signed path is live'
  for:
  - what
- id: permit-compares
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '2000000000'
  - 27
  - '0xdd2da87bdf894ecb5217448c51d658a01301dd4885dfe7c41d1cf8189b6745e3'
  - '0x7e43addd179bbdfc61fb9373efc20a45986b135aab4a7823a15b06700a599be7'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another holder reverts: the recovered address must equal the holder'
  for:
  - what
- id: supply
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: totalSupply()(uint256)
  is: '3000000000000000000000'
  says: 'the token has a 3000000000000000000000 base-unit supply at this address: it is in use here'
  for:
  - notes
- id: name
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: name()(string)
  is: PerlaVerde
  says: the token's name is PerlaVerde
  for:
  - action
  - what
- id: symbol
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: symbol()(string)
  is: PPV
  says: the token's symbol is PPV
  for:
  - action
  - what
- id: paused
  call: '0x28d1ebc0968b11aeb73e524759f32853b34760bb'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-28d1ebc0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PerlaVerde (PPV) proxy at 0x28d1ebc0968b11aeb73e524759f32853b34760bb: EIP-1967 proxy to implementation
    0x897a91c6eea2019fa37934917ddb1c99c9771e17. Its permit recovers the signer with ECDSA/ecrecover and requires
    signer == owner (ERC20PermitUpgradeable.sol lines 64-69; ECDSA.sol lines 148-151); approve sets the caller''s
    own allowance directly. No ERC-1271 selector exists and the ecrecover staticcall forwards all gas. A valid permit
    succeeds at the block and a mismatched owner reverts ERC2612InvalidSigner. A holder whose account takes real
    code loses permit, while an EIP-7702 delegation keeps working and direct approve still works. LOW -> INFORMATIONAL
    PQ-19, liveness. Through the proxy name is PerlaVerde, symbol PPV, totalSupply 3000e18, paused is false, and
    it holds no ETH. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and proxy state/supply match the node."
  claims: "140d32634817cb38956b33bf9000d30fc61abdb311284e946dc97de328962d5d"
related: []
---

## What happens

The PerlaVerde token runs behind this proxy and lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x897a91c6eea2019fa37934917ddb1c99c9771e17#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x897a91c6eea2019fa37934917ddb1c99c9771e17#code) sets the caller's own allowance without a signature.
- [The proxy](https://etherscan.io/address/0x28d1ebc0968b11aeb73e524759f32853b34760bb#code) holds the token's state and delegates calls to the implementation.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, builds the EIP-712 digest over the holder named in the call, and recovers the signer with ECDSA.recover (line 64); it reverts ERC2612InvalidSigner unless the recovered address equals that holder (lines 65-67), then calls _approve(owner, spender, value) (line 69). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 148) and rejects an empty result (lines 149-151). approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature, the same allowance record permit writes. No isValidSignature selector is in the implementation code, so a holder with code has no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so permit reverts for such a holder while approve keeps working. This address is an ERC1967Proxy whose EIP-1967 implementation slot holds 0x897a91c6eea2019fa37934917ddb1c99c9771e17; its fallback delegatecalls that code, so the token state (name PerlaVerde, symbol PPV, 3,000 PPV at 18 decimals, unpaused) lives here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation code, and permit has no branch that asks the holder's account.
- Ruled out: another signed function: the source recovers a signature only in permit; approve, transfer and transferFrom take no signature.
- Ruled out: a closed or broken signed path: a permit call with a fresh valid signature succeeds at the block, and the same signature naming another holder reverts ERC2612InvalidSigner.
- Ruled out: an unused address: the proxy holds a 3000000000000000000000 base-unit supply (3,000 PPV at 18 decimals) and answers name PerlaVerde and symbol PPV at the block.
- Ruled out: a fixed gas amount for the recovery: the compiler forwards all remaining gas to the ecrecover precompile, and nothing here is re-checked later or fails until a holder's account takes real code.
- Ruled out: a rated issue: the dossier lists no replay of this code under EIP-8151, and nothing changes on activation day.
- Ruled out: a locked right: approve sets the caller's own allowance without a signature, so a holder whose account takes real code keeps a direct path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
