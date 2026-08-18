package br.edu.ifpr.todolistif.controller;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import br.edu.ifpr.todolistif.model.Todo;
import br.edu.ifpr.todolistif.repository.TodoRepository;
import br.edu.ifpr.todolistif.exception.EntityNotFoundException;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class TodoController {
    private final TodoRepository todoRepository;

    public TodoController(TodoRepository todoRepository) {
        this.todoRepository = todoRepository;
    }

    // criar uma nova tarefa
    // @ModelAttribute liga os campos do formulario (name="title", name="deadLine")
    // aos atributos do objeto Todo automaticamente
    @PostMapping("/create")
    public String create(@ModelAttribute Todo todo) {
        todoRepository.save(todo);
        return "redirect:/";
    }

    @GetMapping("/")
    public ModelAndView list() { // ModelAndView cria uma visao do modelo, como quero mostrar a saída
        return new ModelAndView(
                "index", Map.of("todos", todoRepository.findAll()));
    }

    // exibe o formulario ja preenchido com os dados da tarefa selecionada
    @GetMapping("/edit/{id}")
    public ModelAndView edit(@PathVariable Long id) {
        Todo todo = todoRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Tarefa com ID " + id + " não encontrada"));
        return new ModelAndView("edit", Map.of("todo", todo));
    }

    // recebe o formulario de edicao e grava a alteracao no banco
    @PostMapping("/update")
    public String update(@ModelAttribute Todo todo) {
        todoRepository.save(todo); // como o id vem preenchido, o JPA faz um UPDATE em vez de um INSERT
        return "redirect:/";
    }

    // deleta uma tarefa
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        if (!todoRepository.existsById(id)) {
            throw new EntityNotFoundException("Tarefa com ID " + id + " não encontrada para exclusão");
        }
        todoRepository.deleteById(id);
        return "redirect:/";
    }

    @GetMapping("/teste/todos") // pra testar no thunder
    @ResponseBody
    public List<Todo> listJson() {
        return todoRepository.findAll();
    }

}
