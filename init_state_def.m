state_to_save = dictionary;
state_to_save('Xe') = out.state.Xe.Data(end);
state_to_save('Ye') = out.state.Ye.Data(end);
state_to_save('Ze') = out.state.Ze.Data(end);
state_to_save('u') = out.state.u.Data(end);
state_to_save('v') = out.state.v.Data(end);
state_to_save('w') = out.state.w.Data(end);
state_to_save('phi') = out.state.phi.Data(end);
state_to_save('theta') = out.state.theta.Data(end);
state_to_save('psi') = out.state.psi.Data(end);
state_to_save('p') = out.state.p.Data(end);
state_to_save('q') = out.state.q.Data(end);
state_to_save('r') = out.state.r.Data(end);

init_state = state_to_save;
save init_state init_state


