# pet-service

The Pet Shelter Helper's model, online. It guesses which pets get adopted soon.
Used in DevOps for AI/ML Systems (T2S). The model comes from Python for AI/ML Systems, Lesson 2.2.

    python3 src/train.py                              # train, save the model, write model/card.json
    python3 -m unittest discover -s tests -v          # test it
    python3 src/evaluate.py                           # quality gate: exit 1 below min_f1
    uvicorn serve:app --app-dir src --port 8000       # put it online
    bash pipeline.sh                                  # train -> test -> gate -> build
