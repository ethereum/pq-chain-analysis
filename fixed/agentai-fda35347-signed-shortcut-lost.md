---
id: agentai-fda35347-signed-shortcut-lost
format: 2
title: Agent A.I. holders lose gasless approvals once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the permit; approve from the account does the same,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  name: AgentAI
  code: verified
  code_url: https://etherscan.io/address/0x1ae8c1133905710facf8eacf9c0b5e29203e96d8#code
  proxy_of: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcce1caf441b054ca7883f0382f1d0b11deffd1a9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve from their own account, or keep an EIP-7702 delegation, before that account takes
  real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 57
  has: function permit(
  says: permit takes the holder, a spender, a value, a deadline and an ECDSA signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  file: ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: address owner = _msgSender(); _approve(owner, spender, value); return true;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 interface is absent too
  for:
  - what
- id: permit-code
  selector: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries the permit function
  for:
  - what
- id: permit-live
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bbd3219d3be0443cdcab2df6f80e5b0d1dadb8af8805c8f1764eac5bc08c27bb10edad22adb2710e15154096c34694128cc0cf3af767a26c71ded4b0a15f72978'
  is: 0x
  says: a permit signed by a fresh account succeeds at the block
  for:
  - action
  - what
- id: permit-wrong
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c19578f5486a653eb409647115dd37087840674dff2994a83dd6b4b3aee9fdb6d1edb063810362d44066085a77e049ae0161f1e6f425092154e880e673810e31f'
  reverts_with: '0x4b800e46'
  says: a signature from another key is refused with ERC2612InvalidSigner
  for:
  - notes
- id: direct
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xe0C97a3e48908F4E83135B4DC4408E9D130d0939'
  is: true
  says: the holder's own account sets the same allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  fn: totalSupply()(uint256)
  is: 178000000000000000000000000
  says: 178,000,000 AGNT exist at the block
  for:
  - evidence-3
- id: name
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  fn: name()(string)
  is: Agent A.I.
  says: the token's name at the block
  for:
  - what
- id: holder
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe0C97a3e48908F4E83135B4DC4408E9D130d0939'
  is: 3097987140832767915914809
  says: an account without code holds about 3.1 million AGNT
  for:
  - evidence-3
- id: holder-code
  code: '0xe0c97a3e48908f4e83135b4dc4408e9d130d0939'
  is: empty
  says: that holder's account has no code at the block
  for:
  - evidence-3
- id: impl
  storage: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001ae8c1133905710facf8eacf9c0b5e29203e96d8'
  says: the proxy runs the implementation whose source is cited
  for:
  - notes
- id: gas-all
  bytecode: '0x1ae8c1133905710facf8eacf9c0b5e29203e96d8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: own-tokens
  call: '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfda35347eb2e27ce5c94830b34785120ec0c4306'
  is: 3113266466155502711112
  says: the proxy holds 3,113 of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fda35347, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Agent A.I. 0xfda35347, an EIP-1967 proxy whose implementation 0x1ae8c113 has verified source
    read at the block: a live ERC-20 (178,000,000 AGNT supply). Its EIP-2612 permit recovers the holder with ECDSA
    and requires the recovered address to be the permit owner, with neither ERC-1271 selector in the code, so a
    holder whose account takes real code loses permit while approve keeps the same act open; nothing is locked,
    so the study''s LOW becomes INFORMATIONAL (PQ-19, impact liveness). The permit path is live: a permit signed
    by a code-less key succeeds on the proxy at the block and the same permit signed by another key reverts ERC2612InvalidSigner.
    No fixed gas amount (the single STATICCALL to address 1 gets GAS). The proxy''s implementation slot names 0x1ae8c113
    at the block. One fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ECDSA only and must equal the named holder, no ERC-1271 selector is present, approve sets the caller's own allowance, and a signed permit succeeds at the block; a PQ-19 notice."
  claims: "80a0dbdf3b49821b8db7a143ace44cc221df5416808b2ec8477dd385a3e92bbb"
related: []
---

## What happens

Agent A.I. is an ERC-20 token: a holder's ECDSA signature to permit sets a spender's allowance, with no check of a contract account's signature. A holder whose account takes real code loses the permit; approve from that account still sets the allowance, and an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x1ae8c1133905710facf8eacf9c0b5e29203e96d8#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x1ae8c1133905710facf8eacf9c0b5e29203e96d8#code) sets the caller's own allowance with no signature, so a holder keeps a direct route.
- [The token](https://etherscan.io/address/0xfda35347eb2e27ce5c94830b34785120ec0c4306#readContract) has 178,000,000 AGNT in supply, and one account without code holds 3.1 million of it.

## Reviewer notes

### Mechanism

0xfda35347 is an ERC-1967 proxy of 0x1ae8c1133905710facf8eacf9c0b5e29203e96d8, an OpenZeppelin v5 ERC20PermitUpgradeable token with OwnableUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 66), reverts with ERC2612InvalidSigner unless the signer equals the owner argument (lines 67-69) and sets that holder's allowance (line 71). ECDSA.recover calls ecrecover (ECDSA.sol, line 148) with all remaining gas and reverts ECDSAInvalidSignature when no address comes back. Nothing asks the holder's account for a signature: neither ERC-1271 selector is in the runtime code. approve (ERC20Upgradeable.sol, lines 149-153) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit fails for that holder; approve stays open and an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 178,000,000e18, owner() is 0xe0c97a3e48908f4e83135b4dc4408e9d130d0939 (an account without code), a permit signed by 0xf39fd6e5 with nonce 0 succeeds, and the same permit signed by 0x70997970 reverts ERC2612InvalidSigner(0x70997970, 0xf39fd6e5).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: permit has no branch that asks the holder's account, and neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: a second signed path: the only recovery in the source is permit; there is no transferWithAuthorization, no meta-transaction and no relay.
- Ruled out: a gas amount fixed on the recovery: the single STATICCALL in the runtime code is to address 1 and is given GAS, so nothing fails for everyone on activation day.
- Ruled out: a signature another party relies on and the contract re-checks later: the signature, the nonce and the allowance change all happen in one call, so nothing is re-checked on chain.
- Ruled out: a closed or dormant path: the token has 178,000,000 AGNT in supply, owner() is set, a permit signed by a fresh account succeeds at the block, and the source has no pause or flag.
- Ruled out: an unused address: the EIP-1967 slot points to the implementation and the proxy answers name(), totalSupply() and permit, so this address is the token in use; the dossier lists no other copy of the code.
- Ruled out: the contract's own holdings as the money at stake: the proxy holds no ETH and 3,113 of its own AGNT (unpriced), so the value at stake is the holders' balances.
- Ruled out: a replay or trace lead: the dossier lists no replay, no recovered signer and no traced transaction for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
