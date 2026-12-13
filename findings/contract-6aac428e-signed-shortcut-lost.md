---
id: contract-6aac428e-signed-shortcut-lost
format: 2
title: Token holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still sets the same allowance directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6aac428e5fd163413803bc9cbce60461d1a0bdbc#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have holders whose accounts will take real code call approve directly instead of signing permits.
evidence_level: source
checks:
- id: permit-sel
  selector: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token dispatches permit
  for: [what]
- id: lib
  bytecode: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  has: "7309247eff67ef1d6312aae5d4812f6fb9ff6516bb"
  says: the token's code names the TokenLib library it calls
  for: [what, evidence-1]
- id: recover
  source: "0x09247eff67ef1d6312aae5d4812f6fb9ff6516bb"
  file: src/TokenLib.sol
  lines: [88, 89]
  has: "require(signatory == issuer, IERC20Permit.InvalidSignature());"
  says: permit recovers the signer with ECDSA and requires the holder named in the call
  for: [what, evidence-1]
- id: approve-src
  source: "0x09247eff67ef1d6312aae5d4812f6fb9ff6516bb"
  file: src/TokenLib.sol
  lines: [38, 42]
  has: "_approve(token, msg.sender, spender, amount, true);"
  says: approve sets the caller's allowance directly
  for: [justification, action, evidence-2]
- id: permit-foreign
  call: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args: ["0x000000000000000000000000000000000000dead", "0x000000000000000000000000000000000000dead", "1", "99999999999", "27", "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"]
  reverts_with: "0xf645eedf"
  says: a permit with a signature that does not recover reverts ECDSAInvalidSignature
  for: [what]
- id: approve-direct
  call: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  fn: approve(address,uint256)(bool)
  args: ["0x000000000000000000000000000000000000dead", "1"]
  from: "0x000000000000000000000000000000000000dead"
  is: "true"
  says: a holder's direct approve goes through at the block
  for: [justification, action, evidence-2]
- id: token-name
  call: "0x6aac428e5fd163413803bc9cbce60461d1a0bdbc"
  fn: name()(string)
  is: "Bifrost Native Token"
  says: the token's name
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: permit recovers the holder with ecrecover in the library and compares it; approve sets the same allowance unsigned; matches signed-shortcut-lost."
  claims: "51f4742efca535d9e3d6cd711e70a58fdf984c3f7ba5d0ffd7b272858ef70269"
related: []
---

## What happens

This token lets a holder set an allowance by an ECDSA permit, recovered in the library it calls and compared with the holder. If a holder's account takes real code, its permits stop working; a direct approve still sets the same allowance.

## Evidence

- [permit](https://etherscan.io/address/0x09247eff67ef1d6312aae5d4812f6fb9ff6516bb#code) recovers the signer with ECDSA and requires the holder named in the call.
- [approve](https://etherscan.io/address/0x09247eff67ef1d6312aae5d4812f6fb9ff6516bb#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is an unverified token (Bifrost Native Token) whose functions call the verified TokenLib library at 0x09247eff, which its code names. permit (TokenLib lines 63-92) recovers the signer with ECDSA.recover (line 88), requires it to be the holder named in the call (line 89) and sets that holder's allowance; approve (lines 38-44) sets the caller's allowance directly. Under EIP-8151 a holder with real code is not recovered and has no ERC-1271 path, so it keeps only approve.

### Checks

- Header facts at block 26,590,000; row 414 of the post-snapshot proxy rows (#524), family `0x6608128c`, alone in its family.
- eth_getCode at block 26,590,000: 3,031 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x6aac428e5fd163413803bc9cbce60461d1a0bdbc: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified TokenLib library and calls on the token (task #561).
