import {gl} from '../../globals';
import ShaderProgram, {Shader} from './ShaderProgram';

class WoodShader extends ShaderProgram {
    constructor(shaders: Array<Shader>) {
        super(shaders);
    }
}

export default WoodShader;