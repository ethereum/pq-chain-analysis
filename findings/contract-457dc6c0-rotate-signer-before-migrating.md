---
id: contract-457dc6c0-rotate-signer-before-migrating
format: 2
title: Signed claims stop if the account that signs them takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signing account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  code: bytecode
  code_url: https://etherscan.io/address/0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Call setOracle with a new key before moving the signing account to real code.
evidence_level: bytecode
checks:
- id: oracle
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  fn: oracle()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the key the contract trusts is set, and it is the owner's own account
  for:
  - what
- id: owner
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  fn: owner()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the account that can replace the oracle key
  for:
  - action
  - what
- id: slot
  storage: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  slot: '0x0b'
  is: '0x000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450'
  says: the storage slot the signature check reads holds that key
  for:
  - evidence-2
- id: cmp
  bytecode: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  has: '0x600b546001600160a01b03166001600160a01b031661175d916001600160a01b0316146114d356'
  says: the recovered address is compared with slot 0x0b, and a mismatch jumps to a revert
  for:
  - evidence-2
  - justification
  - what
- id: badsig-str
  bytecode: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  has: '0x6d426164206f7261636c6520736967'
  says: the revert of the failed comparison carries the text Bad oracle sig
  for:
  - notes
- id: allgas
  bytecode: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  has: '0x60015afa'
  says: the recovery is a STATICCALL to the precompile with all gas, not a fixed amount
  for:
  - what
- id: setoracle
  bytecode: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  has: '0x6109e760018060a01b036000541633146118b4565b600b80546001600160a01b0319166001600160a01b0392909216919091179055'
  says: setOracle requires the caller to be the owner and then writes slot 0x0b
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notowner
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  fn: setOracle(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Not owner
  says: a caller other than the owner is refused
  for:
  - action
  - evidence-3
  - what
- id: claim-ok
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  data: '0x030f06d52fd0fc2c0724dc88bdac85b522c6bf9b29b7ae8e6e62cc2616e47ef286abbf22000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65e000000000000000000000000ac56805515af1552d8ae9ac190050a8e549dd2fb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414fc3d935cbf4f423d2c7c8b6035ed86ed17c3dece62ea3dddf44514b031606657ebd197cf4494830adff0126a7b0abbc4b5177c8af377c28e3367ceb7aa3edbc1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1':
      stateDiff:
        '0x9f02c7cd6233e9ec005e87ab9d2520930e880215801372d0f1ae4bf2598a371b': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the oracle-signed claim goes through once its id is not marked processed
  for:
  - what
- id: claim-key
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  data: '0x030f06d52fd0fc2c0724dc88bdac85b522c6bf9b29b7ae8e6e62cc2616e47ef286abbf22000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65e000000000000000000000000ac56805515af1552d8ae9ac190050a8e549dd2fb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414fc3d935cbf4f423d2c7c8b6035ed86ed17c3dece62ea3dddf44514b031606657ebd197cf4494830adff0126a7b0abbc4b5177c8af377c28e3367ceb7aa3edbc1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1':
      stateDiff:
        '0x9f02c7cd6233e9ec005e87ab9d2520930e880215801372d0f1ae4bf2598a371b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Bad oracle sig
  says: the same signature fails when slot 0x0b holds another address
  for:
  - evidence-2
  - justification
  - what
- id: claim-done
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  data: '0x030f06d52fd0fc2c0724dc88bdac85b522c6bf9b29b7ae8e6e62cc2616e47ef286abbf22000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65e000000000000000000000000ac56805515af1552d8ae9ac190050a8e549dd2fb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414fc3d935cbf4f423d2c7c8b6035ed86ed17c3dece62ea3dddf44514b031606657ebd197cf4494830adff0126a7b0abbc4b5177c8af377c28e3367ceb7aa3edbc1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Already processed
  says: the id of the real claim is already spent
  for:
  - evidence-1
- id: wrong-id
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  data: '0x030f06d52fd0fc2c0724dc88bdac85b522c6bf9b29b7ae8e6e62cc2616e47ef286abbfff000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65e000000000000000000000000ac56805515af1552d8ae9ac190050a8e549dd2fb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414fc3d935cbf4f423d2c7c8b6035ed86ed17c3dece62ea3dddf44514b031606657ebd197cf4494830adff0126a7b0abbc4b5177c8af377c28e3367ceb7aa3edbc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  reverts_with: Bad oracle sig
  says: a signature does not carry over to another id, even from the oracle's account
  for:
  - notes
- id: claim-tx
  tx: '0xa7c0eedecc1c1c50e2942f5e028cb1c393427866c02517d7382089747750b5da'
  to: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  ok: true
  says: the claim transaction sent by the oracle succeeded
  for:
  - evidence-1
- id: mint
  logs: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26148670
  to: 26148670
  count: 1
  has: '0x000000000000000000000000000000000000000000000000000000174876e800'
  says: that block's one Transfer moves 100,000 tokens from the zero address
  for:
  - evidence-1
  - what
- id: issue-mint
  call: '0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe47c3e290303feff8893b6cc49538c6757286450'
  at: 26148709
  is: '1000000000'
  says: the owner's own mint credited the owner, not a recipient
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-457dc6c0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''New tokens stop'' is false, because the owner-only issue(uint256) still mints new tokens
    to the owner with no signature (tx 0x3e6524c8 raised totalSupply by 1,000 and the owner transferred them on);
    only the signed claim path stops, so the title should say that the claims, not new tokens, stop. (the card was
    edited after this answer)'
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The contract mints on a message signed by the oracle key in storage slot 0x0b, and setOracle is owner-only
    (owner and oracle are the same codeless EOA), so that key must be rotated before its account takes real code.
    INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and the owner can replace it first.
    Candidate: the code is unverified and the comparison is proved by a refused/accepted pair with state overrides;
    the recovery forwards all gas, so it is not a gas finding. The owner can still mint to itself with issue, which
    needs no signature, so only the signed claim path stops; the refuter objected to a title that said all new tokens
    stop, and I corrected it.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints need a message signed by the oracle key in storage slot 0x0b, and setOracle is owner-only; the owner is the oracle's account today. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code, and the title was corrected to say signed claims stop because the owner can still issue without a signature."
  claims: "ed5941b87d5641bd224d551a8a79e85ea8e87de3363b83fe76cb1e5ceb11bf57"
related: []
---

## What happens

The contract mints tokens to a recipient when its stored oracle key signs the request. EIP-8151 recovers nothing from an account with real code, so claims stop until the key is replaced; an EIP-7702 delegation still works. The owner, which is the oracle's account today, can install a new key.

## Evidence

- The oracle's signed claim [in this transaction](https://etherscan.io/tx/0xa7c0eedecc1c1c50e2942f5e028cb1c393427866c02517d7382089747750b5da) minted 100,000 tokens; sending it again now reverts Already processed.
- The [code](https://etherscan.io/address/0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1#code) compares the recovered address with the stored key: the same signature reverts Bad oracle sig once that slot holds another address.
- setOracle [in the same code](https://etherscan.io/address/0x457dc6c0508fe64cfdc56dbc592895a011eb1ae1#code) writes that key and refuses every caller but the owner.

## Reviewer notes

### Mechanism

The claim functions 0x030f06d5 and 0x89ae735c build a message hash from the request fields, prefix it as an Ethereum signed message, recover the signer with ecrecover (address 0x01, all gas) and require the result to equal the address in storage slot 0x0b (oracle()), reverting with 'Bad oracle sig' otherwise. On a match the request id is marked processed (mapping at slot 0x0e), a lock record is appended (array at slot 0x0f), and the amount is added to totalLocked (0x0c), totalMinted (0x0d), totalSupply (0x02) and balances[recipient] (mapping at slot 0x01), with a Transfer event from the zero address. setOracle(address) requires msg.sender to be the address in slot 0x00 (owner()) and rewrites slot 0x0b; oracle() and owner() are the getters of those two slots. Neither an ERC-1271 path nor a second recovery site exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the one recovery site is a STATICCALL to 0x01 with all gas forwarded (60015afa), so the higher price cannot exhaust it; this is not a gas finding.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the precompile call is the only recovery.
- Ruled out: The caller being trusted instead of the key: the real calldata with its id changed still reverts 'Bad oracle sig' when sent from the oracle's own account.
- Ruled out: The key being unset or a contract: slot 0x0b holds 0xe47c3e290303feff8893b6cc49538c6757286450, an account with no code and nonce 387 that sent the claim transaction.
- Ruled out: The path being closed: the contract is not paused and the claim transaction succeeded at block 26,148,670.
- Ruled out: A direct path for the same act: the owner can mint to itself with issue (its balance became 1e9 at block 26,148,709) and then transfer, but that is the owner's own route; the oracle-signed claim is what credits an arbitrary recipient.
- Ruled out: Other copies: the study's family holds this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
