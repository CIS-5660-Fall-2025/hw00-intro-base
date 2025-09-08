import {vec3, vec4} from 'gl-matrix';
import Drawable from '../rendering/gl/Drawable';
import {gl} from '../globals';

class Cube extends Drawable {
  indices: Uint32Array;
  positions: Float32Array;
  normals: Float32Array;
  center: vec4;

  constructor(center: vec3) {
    super();
    this.center = vec4.fromValues(center[0], center[1], center[2], 1);
  }

  create() {
    let positions = [];
    let normals = [];
    let indices = [];
    let vertCount = 0;

    for(let p = 0; p < 8; p++) {
      let minX = -1.0 + p * 0.25;
      let maxX = minX + 0.24;

      positions.push(minX, -1, 1, 1);
      positions.push(maxX, -1, 1, 1);
      positions.push(maxX, 1, 1, 1);
      positions.push(minX, 1, 1, 1);
      for(let i = 0; i < 4; i++) normals.push(0, 0, 1, 0);

      positions.push(minX, -1, -1, 1);
      positions.push(minX, 1, -1, 1);
      positions.push(maxX, 1, -1, 1);
      positions.push(maxX, -1, -1, 1);
      for(let i = 0; i < 4; i++) normals.push(0, 0, -1, 0);

      positions.push(minX, 1, -1, 1);
      positions.push(minX, 1, 1, 1);
      positions.push(maxX, 1, 1, 1);
      positions.push(maxX, 1, -1, 1);
      for(let i = 0; i < 4; i++) normals.push(0, 1, 0, 0);

      positions.push(minX, -1, -1, 1);
      positions.push(maxX, -1, -1, 1);
      positions.push(maxX, -1, 1, 1);
      positions.push(minX, -1, 1, 1);
      for(let i = 0; i < 4; i++) normals.push(0, -1, 0, 0);

      positions.push(maxX, -1, -1, 1);
      positions.push(maxX, 1, -1, 1);
      positions.push(maxX, 1, 1, 1);
      positions.push(maxX, -1, 1, 1);
      for(let i = 0; i < 4; i++) normals.push(1, 0, 0, 0);

      positions.push(minX, -1, -1, 1);
      positions.push(minX, -1, 1, 1);
      positions.push(minX, 1, 1, 1);
      positions.push(minX, 1, -1, 1);
      for(let i = 0; i < 4; i++) normals.push(-1, 0, 0, 0);

      positions.push(maxX, -1, -1, 1);
      positions.push(maxX, -1, 1, 1);
      positions.push(maxX, 1, 1, 1);
      positions.push(maxX, 1, -1, 1);
      for(let i = 0; i < 4; i++) normals.push(1, 0, 0, 0);

      positions.push(minX, -1, -1, 1);
      positions.push(minX, 1, -1, 1);
      positions.push(minX, 1, 1, 1);
      positions.push(minX, -1, 1, 1);
      for(let i = 0; i < 4; i++) normals.push(-1, 0, 0, 0);

      for(let face = 0; face < 8; face++) {
        let faceOffset = vertCount + face * 4;
        indices.push(faceOffset, faceOffset + 1, faceOffset + 2);
        indices.push(faceOffset, faceOffset + 2, faceOffset + 3);
      }

      vertCount += 32;
    }

    this.indices = new Uint32Array(indices);
    this.normals = new Float32Array(normals);
    this.positions = new Float32Array(positions);

    this.generateIdx();
    this.generatePos();
    this.generateNor();

    this.count = this.indices.length;
    gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, this.bufIdx);
    gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, this.indices, gl.STATIC_DRAW);

    gl.bindBuffer(gl.ARRAY_BUFFER, this.bufNor);
    gl.bufferData(gl.ARRAY_BUFFER, this.normals, gl.STATIC_DRAW);

    gl.bindBuffer(gl.ARRAY_BUFFER, this.bufPos);
    gl.bufferData(gl.ARRAY_BUFFER, this.positions, gl.STATIC_DRAW);
  }
}

export default Cube;