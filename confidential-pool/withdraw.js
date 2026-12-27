// The USDT confidential pool 0x29abf1a0: whoever knows a user's secret withdraws that user's balance to any account.
// Fork of block 26,720,000:
//   anvil --fork-url <archive node> --fork-block-number 26720000 --auto-impersonate --port 8613
// The burn prover is the team's own, at the commit of 2021-01-15, the day the pool was deployed:
//   git clone https://github.com/suterusu-team/suterusu-protocol-public sut && git -C sut checkout daf060f
//   npm i bn.js@5.1.3 elliptic@6.5.3 web3-eth-abi@1.3.0 web3-utils@1.3.0
//   PROVER=$PWD/sut NODE_PATH=$PWD/node_modules node withdraw.js
const BN = require('bn.js'), ABI = require('web3-eth-abi'), { soliditySha3, keccak256 } = require('web3-utils');
const bn128 = require(process.env.PROVER + '/lib/utils/bn128.js'), utils = require(process.env.PROVER + '/lib/utils/utils.js');
const BurnProver = require(process.env.PROVER + '/lib/prover/burn.js');
const POOL = '0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58', USDT = '0xdac17f958d2ee523a2206206994597c13d831ec7';
const USER = '0x' + '11'.repeat(20), OTHER = '0x' + '22'.repeat(20), P = '(bytes32,bytes32)', UNITS = 50000;
let id = 0;
const rpc = async (method, ...params) => (await fetch('http://127.0.0.1:8613', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ jsonrpc: '2.0', id: ++id, method, params }) })).json();
const enc = (sig, args) => { // points are encoded as static pairs
    const types = sig.slice(sig.indexOf('(') + 1, -1).replace(/\(bytes32,bytes32\)/g, 'bytes32[2]').split(',').filter(Boolean);
    return keccak256(sig).slice(0, 10) + ABI.encodeParameters(types, args).slice(2);
};
const view = async (to, sig, args = []) => (await rpc('eth_call', { to, data: enc(sig, args) }, 'latest')).result;
const num = async (...a) => Number(BigInt(await view(...a)));
const reason = (e) => e.data && e.data.startsWith && e.data.startsWith('0x08c379a0') ? ABI.decodeParameter('string', '0x' + e.data.slice(10)) : e.message;
async function send(from, to, sig, args) {
    const tx = { from, to, data: enc(sig, args), gas: '0x7a1200' };
    const dry = await rpc('eth_call', tx, 'latest');
    if (dry.error) return 'refused: ' + reason(dry.error);
    const h = (await rpc('eth_sendTransaction', tx)).result;
    let r; while (!(r = (await rpc('eth_getTransactionReceipt', h)).result)) await new Promise((s) => setTimeout(s, 200));
    return r.status === '0x1' ? 'ok' : 'failed';
}
const usdt = async (a) => (await num(USDT, 'balanceOf(address)', [a])) / 1e6;
async function epoch() {
    const b = (await rpc('eth_getBlockByNumber', 'latest', false)).result, len = await num(POOL, 'epochLength()');
    return { len, base: await num(POOL, 'epochBase()'), number: Number(b.number), time: Number(b.timestamp) };
}
async function burnArgs(keypair, amount, before, sender) { // the balance the prover needs is read from the pool itself
    const y = bn128.serialize(keypair.y), e = await epoch(), next = Math.floor((e.base ? e.time + 1 : e.number + 1) / e.len);
    const raw = (await rpc('eth_call', { to: POOL, data: keccak256('getBalance(' + P + '[],uint256)').slice(0, 10) + ABI.encodeParameters(['bytes32[2][]', 'uint256'], [[y], next]).slice(2) }, 'latest')).result;
    const [[cl, cr]] = ABI.decodeParameter('bytes32[2][2][]', raw);
    const CL = bn128.unserialize(cl).add(bn128.curve.g.mul(new BN(amount)).neg());
    const plain = bn128.unserialize(cl).add(bn128.unserialize(cr).mul(keypair.x).neg()); // decrypts to g^balance
    const proof = new BurnProver().generateProof({ CLn: bn128.serialize(CL), CRn: cr, y, epoch: next, sender }, { sk: keypair.x, bDiff: before - amount });
    return { opens: plain.eq(bn128.curve.g.mul(new BN(before))), args: [y, amount, bn128.serialize(utils.u(next, keypair.x)), proof.serialize(), '0x' + '00'.repeat(32)] };
}
(async () => {
    const undo = (await rpc('evm_snapshot')).result, unit = await num(POOL, 'unit()'), user = utils.keyPairFromSecret('a test secret'), wrong = utils.keyPairFromSecret('another secret');
    const y = bn128.serialize(user.y), [c, s] = utils.sign(POOL, user), e = await epoch();
    console.log(`unit ${unit / 1e6} USDT, epoch ${e.len} ${e.base ? 'seconds' : 'blocks'}; the pool holds ${await usdt(POOL)} USDT`);
    for (const a of [USER, OTHER]) await rpc('anvil_setBalance', a, '0xde0b6b3a7640000');
    const slot = soliditySha3({ t: 'bytes', v: ABI.encodeParameters(['address', 'uint256'], [USER, 2]) });
    await rpc('anvil_setStorageAt', USDT, slot, '0x' + (UNITS * unit).toString(16).padStart(64, '0'));
    console.log('USER starts with', await usdt(USER), 'USDT, OTHER with', await usdt(OTHER));
    console.log('USER registers its key:', await send(USER, POOL, 'register(' + P + ',uint256,uint256)', [y, c, s]));
    console.log('USER approves and deposits:', await send(USER, USDT, 'approve(address,uint256)', [POOL, UNITS * unit]), await send(USER, POOL, 'fund(' + P + ',uint256,bytes)', [y, UNITS, '0x' + '00'.repeat(32)]));
    console.log('USER now has', await usdt(USER), 'USDT');
    const at = (await epoch()).number; // the deposit counts from the next epoch; stop in its middle, so the test call and the block share it
    await rpc('anvil_mine', '0x' + ((Math.floor(at / e.len) + 1) * e.len + 5 - at).toString(16), '0xc');
    const sig = 'burn(' + P + ',uint256,' + P + ',bytes,bytes)';
    const bad = await burnArgs({ x: wrong.x, y: user.y }, 1000, UNITS, OTHER);
    console.log('OTHER burns with a wrong secret:', await send(OTHER, POOL, sig, bad.args));
    let good = await burnArgs(user, UNITS, UNITS, OTHER);
    console.log('the secret decrypts the balance read from the pool:', good.opens);
    const changed = [...good.args]; changed[3] = changed[3].slice(0, -1) + (changed[3].endsWith('0') ? '1' : '0');
    console.log('OTHER burns with one digit of the proof changed:', await send(OTHER, POOL, sig, changed));
    console.log('a third account sends the same proof:', await send('0x' + '33'.repeat(20), POOL, sig, good.args));
    good = await burnArgs(user, UNITS, UNITS, OTHER);
    console.log('OTHER burns with the secret:', await send(OTHER, POOL, sig, good.args));
    console.log('USER ends with', await usdt(USER), 'USDT, OTHER with', await usdt(OTHER), '; the pool holds', await usdt(POOL));
    await rpc('evm_revert', undo);
})();
