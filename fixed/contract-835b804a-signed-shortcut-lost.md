---
id: contract-835b804a-signed-shortcut-lost
format: 2
title: ABC Stablecoin holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: The signed permit path stops for an account that takes real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x835b804a52196135ee138ce75b92fc95a660694e'
  code: bytecode
  code_url: https://etherscan.io/address/0x835b804a52196135ee138ce75b92fc95a660694e#code
  proxy_of: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ff34448ab0abb4b7a89e29ac8d2b51552705c11'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: proxy-src
  source: '0x835b804a52196135ee138ce75b92fc95a660694e'
  file: solc_0.8/openzeppelin/proxy/Proxy.sol
  lines:
  - 22
  - 41
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy's fallback delegatecalls the implementation
  for:
  - evidence-1
  - what
- id: proxy-fallback
  source: '0x835b804a52196135ee138ce75b92fc95a660694e'
  file: solc_0.8/openzeppelin/proxy/transparent/TransparentUpgradeableProxy.sol
  lines:
  - 46
  - 53
  has: if (msg.sender == _getAdmin()) { _; } else { _fallback(); }
  says: non-admin calls take the fallback to the implementation
  for:
  - evidence-1
  - what
- id: impl-slot
  storage: '0x835b804a52196135ee138ce75b92fc95a660694e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000ad606130393592be1ace97c95dc2a4a2d9c260b'
  says: the proxy's EIP-1967 implementation slot names 0x0ad606130393592be1ace97c95dc2a4a2d9c260b
  for:
  - evidence-1
  - what
- id: impl-code
  code: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  is: contract
  bytes: 23298
  says: the implementation holds 23,298 bytes of contract code
  for:
  - evidence-1
  - what
- id: name
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: name()(string)
  is: ABC Stablecoin
  says: the token answers ABC Stablecoin to name() at the block
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: symbol()(string)
  is: ABC
  says: the token answers ABC to symbol() at the block
  for:
  - evidence-1
  - what
- id: supply
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: totalSupply()(uint256)
  is: 500000000000000000000
  says: totalSupply() is 500 ABC at the block
  for:
  - evidence-1
  - what
- id: paused
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: owner()(address)
  is: '0x8F4b22e6817984D376E8A1fa8F04eDB705673C9e'
  says: owner() is 0x8F4b22e6817984D376E8A1fa8F04eDB705673C9e at the block
  for:
  - notes
- id: permit-sel
  selector: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-2
  - what
- id: approve-sel
  selector: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - evidence-3
  - what
- id: no3009a
  selector: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the implementation holds no EIP-3009 transferWithAuthorization selector
  for:
  - notes
- id: no3009b
  selector: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the implementation holds no EIP-3009 receiveWithAuthorization selector
  for:
  - notes
- id: no3009c
  selector: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the implementation holds no EIP-3009 cancelAuthorization selector
  for:
  - notes
- id: permit-typehash
  bytecode: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-2
  - what
- id: ecdsa-recover
  bytecode: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271old
  bytecode: '0x0ad606130393592be1ace97c95dc2a4a2d9c260b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x0a2783303c48146d494b677f54f7184a4f0035e218c4a6b4025fc32499082559'
  - '0x2f53a844cdccd51966e77630d78fc60ff17a5dac5ca52f36a901db5a836bd72d'
  is: []
  says: a permit signed by a fresh account is accepted at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-wrong
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8F4b22e6817984D376E8A1fa8F04eDB705673C9e'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x0a2783303c48146d494b677f54f7184a4f0035e218c4a6b4025fc32499082559'
  - '0x2f53a844cdccd51966e77630d78fc60ff17a5dac5ca52f36a901db5a836bd72d'
  reverts_with: '0x4b800e46'
  says: the same signature named to another holder reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-stub
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 2000000000
  - 28
  - '0x0a2783303c48146d494b677f54f7184a4f0035e218c4a6b4025fc32499082559'
  - '0x2f53a844cdccd51966e77630d78fc60ff17a5dac5ca52f36a901db5a836bd72d'
  reverts_with: '0x4b800e46'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit reverts identically when the named holder answers ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x835b804a52196135ee138ce75b92fc95a660694e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve call from a holder returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-sets
  call: '0x2222222222222222222222222222222222222222'
  data: '0x12345678'
  is: '0x00000000000000000000000000000000000000000000000000000000000004d200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x63095ea7b360e01b60005273000000000000000000000000000000000000dead6004526104d26024526000600060446000600073835b804a52196135ee138ce75b92fc95a660694e5af160805263dd62ed3e60e01b60005273222222222222222222222222222222222222222260045273000000000000000000000000000000000000dead6024526020606060446000600073835b804a52196135ee138ce75b92fc95a660694e5af160a05260606060f3'
  says: approve from the caller sets allowance[msg.sender][spender] to 1234 and returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-sets
  call: '0x2222222222222222222222222222222222222222'
  data: '0x12345678'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x63d505accf60e01b600052737e5f4552091a69125d5dfcb7b8c2659029395bdf60045273000000000000000000000000000000000000dead6024526103e86044526377359400606452601c6084527f0a2783303c48146d494b677f54f7184a4f0035e218c4a6b4025fc3249908255960a4527f2f53a844cdccd51966e77630d78fc60ff17a5dac5ca52f36a901db5a836bd72d60c452600060006100e46000600073835b804a52196135ee138ce75b92fc95a660694e5af16101205263dd62ed3e60e01b600052737e5f4552091a69125d5dfcb7b8c2659029395bdf60045273000000000000000000000000000000000000dead602452602061014060446000600073835b804a52196135ee138ce75b92fc95a660694e5af161016052610060610120f3'
  says: permit sets allowance[owner][spender] to 1000 for the fresh account's signature
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns an address only for empty code or an EIP-7702 delegation
  for:
  - action
  - justification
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
- who: r-835b804a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 candidate card (bytecode evidence, implementation 0x0ad60613 unverified):
    ABC Stablecoin proxy permit uses ECDSA only with no ERC-1271 or EIP-3009 selectors, direct approve stays open;
    name ABC Stablecoin, supply 500 ABC, owner 0x8F4b...3C9e, not paused'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; proxy slot names unverified implementation 0x0ad60613 with permit ECDSA-only (no ERC-1271 or EIP-3009 selectors), direct approve works; candidate status kept on bytecode evidence."
  claims: "03a7177a91764382c85e9cf051d0df1cfb12787dc7834d3ffe151d3201b86291"
related: []
---

## What happens

The ABC Stablecoin proxy delegates its token calls to an implementation that carries an ERC-20 with permit. A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [proxy](https://etherscan.io/address/0x835b804a52196135ee138ce75b92fc95a660694e#code) delegates calls to an implementation carrying an ERC-20 token; name is ABC Stablecoin, totalSupply 500 ABC.
- [permit](https://etherscan.io/address/0x0ad606130393592be1ace97c95dc2a4a2d9c260b#code) recovers the signer with ECDSA and requires it to equal the named holder; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x0ad606130393592be1ace97c95dc2a4a2d9c260b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Proxy 0x835b804a52196135ee138ce75b92fc95a660694e is a verified OpenZeppelin TransparentUpgradeableProxy; its fallback delegatecalls the implementation at the EIP-1967 slot = 0x0ad606130393592be1ace97c95dc2a4a2d9c260b (23,298 bytes, unverified). The implementation holds permit (0xd505accf) and approve (0x095ea7b3), the EIP-2612 Permit type hash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 and an ECDSA recovery sequence that STATICCALLs precompile 1 with all remaining gas (GAS before STATICCALL at offset 0x4361). permit accepts a fresh account's signature and a helper call reads allowance[owner][spender] = 1000 afterwards; the same signature named to another holder reverts ERC2612InvalidSigner(recovered, owner), and a stub holder answering 0x1626ba7e gets the same revert. approve sets allowance[msg.sender][spender] = 1234 (helper check). At the block name() is ABC Stablecoin, totalSupply() is 500 ABC, owner() is 0x8F4b22e6817984D376E8A1fa8F04eDB705673C9e and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and a permit naming a stub holder whose code returns the 0x1626ba7e magic value reverts with the same ERC2612InvalidSigner error.
- Ruled out: a fixed gas amount on the recovery: the ecrecover STATICCALL forwards all remaining gas (GAS before STATICCALL at offset 0x4361), and a valid permit succeeds at the block.
- Ruled out: another ECDSA-signed shortcut: the EIP-3009 transferWithAuthorization, receiveWithAuthorization and cancelAuthorization selectors are absent; the permit selector and EIP-2612 Permit type hash are present.
- Ruled out: a locked path: permit only sets an allowance, and approve from the caller sets allowance[msg.sender][spender] = 1234 without a signature, so the same act stays open by a direct call.
- Ruled out: a signature checked later after another party relied on it: permit recovers and uses the signature in the same call.
- Ruled out: an unused address: name() is ABC Stablecoin, totalSupply() is 500 ABC, owner() is 0x8F4b22e6817984D376E8A1fa8F04eDB705673C9e and paused() is false at the block; the dossier lists no copies.
- Ruled out: a pause or cap that closes the permit path at the block: paused() is false and a valid permit runs in the helper check; the deadline is the caller's argument.
- Ruled out: the implementation address as the card's subject: the code runs behind proxy 0x835b804a52196135ee138ce75b92fc95a660694e, which holds the token state; this card describes this proxy address alone.
- Ruled out: a sender gas limit failure: the dossier lists no replays for this code family, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
