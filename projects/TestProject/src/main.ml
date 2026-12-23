function main(args)
  cat = Cat("Foo")
  print cat.name

  cat.setName("Fay")   
  print cat.name

  cat.setName("Nala")
  print cat.name

  return 0
end function


class Cat       
  name="unnamed"
  
  function Cat(name)      
    this.name = name
  end function

  function setName(name)
     this.name = name
  end function

end class